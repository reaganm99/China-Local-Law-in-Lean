import Std

/- 《中山市海绵城市建设管理条例》
中山市人民代表大会常务委员会 · 索引公布日 2025-04-11，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
-/

namespace LocalLaw.«广东省».«中山市».«中山市海绵城市建设管理条例»

/- 原文
第二十五条　火炬开发区管委会、翠亨新区管委会比照镇人民政府、街道办事处的有关规定执行本条例。
-/

/- 两个管委会比照执行条例。火炬开发区管委会、翠亨新区管委会比照镇政府和街道办事处的有关规定执行。 -/
def appliesByReference (authority : String) : Bool :=
  authority == "火炬开发区管委会" || authority == "翠亨新区管委会"

theorem cuihengCommitteeAppliesByReference :
    appliesByReference "翠亨新区管委会" = true := by decide

example : appliesByReference "火炬开发区管委会" = true := by decide
example : appliesByReference "市人民政府" = false := by decide

end LocalLaw.«广东省».«中山市».«中山市海绵城市建设管理条例»
