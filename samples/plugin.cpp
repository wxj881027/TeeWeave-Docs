#include <teeweave/sdk.hpp>

#include <cmath>

namespace
{
class CLessonMath
{
    teeweave::Host m_Host;

    static TwValue Length(void *, const TwCall *pCall)
    {
        const double X = pCall->args[0].number;
        const double Y = pCall->args[1].number;
        const double Result = std::hypot(X, Y);
        if(!std::isfinite(Result))
            return TwError("vector length out of range");
        return TwNumber(Result);
    }

public:
    explicit CLessonMath(teeweave::Host Host) : m_Host(Host) {}

    bool Load()
    {
        return m_Host.Provide("lesson.math.length", "number,number->number",
            "Length of a 2D vector.", Length, this);
    }
};
}

extern "C" TW_EXPORT const TwPlugin *TeeWeavePlugin(uint32_t Major, uint32_t)
{
    return teeweave::Plugin<CLessonMath>(Major, "lesson.math");
}
