import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第四条（节选）　下列规范性文件，应当报送市人大常委会备案：（一）市人民政府制定的规章；（二）市人民政府发布的决定、命令、规定、办法、细则等；
列举前两项分别核对
-/
def check_70986d3f0121_4 : Rule :=
  ⟨"下列规范性文件，应当报送市人大常委会备案", .must, "市人民政府制定的规章", "市人民政府发布的决定、命令、规定、办法、细则等"⟩
theorem rule_70986d3f0121_4 (e : Evidence) (i : Position) :
    review check_70986d3f0121_4 e i = .fulfilled ↔
    e.applies check_70986d3f0121_4 i (words check_70986d3f0121_4 i) = .yes ∧
    e.fact check_70986d3f0121_4 i (words check_70986d3f0121_4 i) = .yes :=
  positive_iff check_70986d3f0121_4 e i
example : tests check_70986d3f0121_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三十八条（节选）　改动城市公共排水设施的行为包括：（一）自建排水设施接入城市公共排水设施的；（二）临时封堵城市公共排水设施的；
列举前两项归类核对
-/
def check_8af34adee6d2_38 : Rule :=
  ⟨"改动城市公共排水设施的行为包括", .member, "自建排水设施接入城市公共排水设施的", "临时封堵城市公共排水设施的"⟩
theorem rule_8af34adee6d2_38 (e : Evidence) (i : Position) :
    review check_8af34adee6d2_38 e i = .listed ↔
    e.applies check_8af34adee6d2_38 i (words check_8af34adee6d2_38 i) = .yes ∧
    e.fact check_8af34adee6d2_38 i (words check_8af34adee6d2_38 i) = .yes :=
  positive_iff check_8af34adee6d2_38 e i
example : tests check_8af34adee6d2_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
