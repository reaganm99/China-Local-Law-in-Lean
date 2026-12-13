import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十三条（节选）　重点管理区实行犬只准养登记制度。
制度运行与推行核对
-/
def check_7b35da58f37a_13 : Rule :=
  ⟨"重点管理区", .stated, "", .operate, none, "犬只准养登记制度"⟩
theorem rule_7b35da58f37a_13 (e : Evidence) :
    review check_7b35da58f37a_13 e = .matched ↔ confirmed check_7b35da58f37a_13 e :=
  matched_iff check_7b35da58f37a_13 e
example : tests check_7b35da58f37a_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第十六条（节选）　出租汽车经营实行服务质量考评制度。
制度运行与推行核对
-/
def check_3235b669d0ec_16 : Rule :=
  ⟨"出租汽车经营", .stated, "", .operate, none, "服务质量考评制度"⟩
theorem rule_3235b669d0ec_16 (e : Evidence) :
    review check_3235b669d0ec_16 e = .matched ↔ confirmed check_3235b669d0ec_16 e :=
  matched_iff check_3235b669d0ec_16 e
example : tests check_3235b669d0ec_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
