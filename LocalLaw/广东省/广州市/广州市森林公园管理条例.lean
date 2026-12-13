import Std

/- 《广州市森林公园管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
-/

namespace LocalLaw.«广东省».«广州市».«广州市森林公园管理条例»

/- 原文
第七条　森林公园按国家规定的森林风景资源质量、环境质量及旅游开发条件等标准，分为国家级、省级、市级和区级。
-/

/- 森林公园级别。依据国家规定标准的分级结果，范围为国家级、省级、市级和区级。 -/
inductive CandidateParkLevel where
  | national | provincial | municipal | district | other

def recognizedForestParkLevel (level : CandidateParkLevel) : Bool :=
  match level with
  | .national | .provincial | .municipal | .district => true
  | .other => false

theorem districtIsRecognizedForestParkLevel : recognizedForestParkLevel .district = true := rfl

example : recognizedForestParkLevel .provincial = true := rfl
example : recognizedForestParkLevel .other = false := rfl

end LocalLaw.«广东省».«广州市».«广州市森林公园管理条例»
