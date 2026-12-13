import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第十八条（节选）　古城区内实施交通限制管理。
制度运行与推行核对
-/
def check_5b7b12dccc7e_18 : Rule :=
  ⟨"古城区内", .stated, "", .implement, none, "交通限制管理"⟩
theorem rule_5b7b12dccc7e_18 (e : Evidence) :
    review check_5b7b12dccc7e_18 e = .matched ↔ confirmed check_5b7b12dccc7e_18 e :=
  matched_iff check_5b7b12dccc7e_18 e
example : tests check_5b7b12dccc7e_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五条（节选）　县级以上人民政府文物行政部门对本行政区域内的文物保护实施监督管理。
制度运行与推行核对
-/
def check_b8ccdbd0218a_5 : Rule :=
  ⟨"县级以上人民政府文物行政部门对本行政区域内的文物保护", .stated, "", .implement, none, "监督管理"⟩
theorem rule_b8ccdbd0218a_5 (e : Evidence) :
    review check_b8ccdbd0218a_5 e = .matched ↔ confirmed check_b8ccdbd0218a_5 e :=
  matched_iff check_b8ccdbd0218a_5 e
example : tests check_b8ccdbd0218a_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
