import Std

/- 《呼和浩特市海绵城市建设管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市海绵城市建设管理条例»

/- 原文
第二十四条　禁止对海绵城市设施实施下列危害行为：
（一）向海绵城市设施倾倒垃圾、渣土、施工泥浆、粪便等易堵塞物；
（二）向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（三）向海绵城市设施倾倒融雪剂或者含融雪剂的冰雪；
（四）其他危害海绵城市设施安全的行为。
-/

/- 海绵城市设施危害行为。倾倒易堵塞物或者融雪剂类物质即命中相应的禁止情形。 -/
def article24DumpingProhibited (intoFacility clogging deicer saltedSnow : Bool) : Bool :=
  intoFacility && (clogging || deicer || saltedSnow)

theorem saltedSnowDumpingProhibited (clogging deicer : Bool) :
    article24DumpingProhibited true clogging deicer true = true := by
  cases clogging <;> cases deicer <;> decide

example : article24DumpingProhibited true true false false = true := by decide
example : article24DumpingProhibited false false true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市海绵城市建设管理条例»
