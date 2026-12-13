import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十四条（节选）　市人民政府及其有关部门应当建立和完善城市公共服务体系，
制度建立和完善分项核对
-/
def check_e574ee3bd24c_14 : Rule :=
  ⟨"市人民政府及其有关部门", .duty, "", .establish, (some .improve), "城市公共服务体系"⟩
theorem rule_e574ee3bd24c_14 (e : Evidence) :
    review check_e574ee3bd24c_14 e = .matched ↔ confirmed check_e574ee3bd24c_14 e :=
  matched_iff check_e574ee3bd24c_14 e
example : tests check_e574ee3bd24c_14 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
