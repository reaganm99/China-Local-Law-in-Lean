import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_b7e42252e9a9_26 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_b7e42252e9a9_26 (e : Evidence) :
    review check_b7e42252e9a9_26 e = branch check_b7e42252e9a9_26 ↔ matched check_b7e42252e9a9_26 e :=
  branch_iff check_b7e42252e9a9_26 e
example : tests check_b7e42252e9a9_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第二条（节选）　法律、法规另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_2f7c55b5111f_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_2f7c55b5111f_2 (e : Evidence) :
    review check_2f7c55b5111f_2 e = branch check_2f7c55b5111f_2 ↔ matched check_2f7c55b5111f_2 e :=
  branch_iff check_2f7c55b5111f_2 e
example : tests check_2f7c55b5111f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_2f7c55b5111f_32 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_2f7c55b5111f_32 (e : Evidence) :
    review check_2f7c55b5111f_32 e = branch check_2f7c55b5111f_32 ↔ matched check_2f7c55b5111f_32 e :=
  branch_iff check_2f7c55b5111f_32 e
example : tests check_2f7c55b5111f_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第二条（节选）　法律、法规已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_93011bd100b7_2 : Rule :=
  ⟨"", "法律、法规已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_93011bd100b7_2 (e : Evidence) :
    review check_93011bd100b7_2 e = branch check_93011bd100b7_2 ↔ matched check_93011bd100b7_2 e :=
  branch_iff check_93011bd100b7_2 e
example : tests check_93011bd100b7_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_93011bd100b7_54 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_93011bd100b7_54 (e : Evidence) :
    review check_93011bd100b7_54 e = branch check_93011bd100b7_54 ↔ matched check_93011bd100b7_54 e :=
  branch_iff check_93011bd100b7_54 e
example : tests check_93011bd100b7_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二条（节选）　法律、法规对地下水保护和管理另有规定的，依照其规定。
另有规定援引核对
-/
def check_1df3539796b1_2 : Rule :=
  ⟨"", "法律、法规对地下水保护和管理另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_1df3539796b1_2 (e : Evidence) :
    review check_1df3539796b1_2 e = branch check_1df3539796b1_2 ↔ matched check_1df3539796b1_2 e :=
  branch_iff check_1df3539796b1_2 e
example : tests check_1df3539796b1_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二条（节选）　法律、法规对城市管理活动另有规定的，依照其规定。
另有规定援引核对
-/
def check_bdbdb847ecdf_2 : Rule :=
  ⟨"", "法律、法规对城市管理活动另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_bdbdb847ecdf_2 (e : Evidence) :
    review check_bdbdb847ecdf_2 e = branch check_bdbdb847ecdf_2 ↔ matched check_bdbdb847ecdf_2 e :=
  branch_iff check_bdbdb847ecdf_2 e
example : tests check_bdbdb847ecdf_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_bdbdb847ecdf_35 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_bdbdb847ecdf_35 (e : Evidence) :
    review check_bdbdb847ecdf_35 e = branch check_bdbdb847ecdf_35 ↔ matched check_bdbdb847ecdf_35 e :=
  branch_iff check_bdbdb847ecdf_35 e
example : tests check_bdbdb847ecdf_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第二条（节选）　法律、法规对城市绿化及其监督管理活动已有规定的，依照其规定。
另有规定援引核对
-/
def check_5a6c76bd6ca1_2 : Rule :=
  ⟨"", "法律、法规对城市绿化及其监督管理活动已有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_5a6c76bd6ca1_2 (e : Evidence) :
    review check_5a6c76bd6ca1_2 e = branch check_5a6c76bd6ca1_2 ↔ matched check_5a6c76bd6ca1_2 e :=
  branch_iff check_5a6c76bd6ca1_2 e
example : tests check_5a6c76bd6ca1_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_5a6c76bd6ca1_35 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_5a6c76bd6ca1_35 (e : Evidence) :
    review check_5a6c76bd6ca1_35 e = branch check_5a6c76bd6ca1_35 ↔ matched check_5a6c76bd6ca1_35 e :=
  branch_iff check_5a6c76bd6ca1_35 e
example : tests check_5a6c76bd6ca1_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_f91168fe104d_29 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f91168fe104d_29 (e : Evidence) :
    review check_f91168fe104d_29 e = branch check_f91168fe104d_29 ↔ matched check_f91168fe104d_29 e :=
  branch_iff check_f91168fe104d_29 e
example : tests check_f91168fe104d_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_409d5a319aa2_55 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_409d5a319aa2_55 (e : Evidence) :
    review check_409d5a319aa2_55 e = branch check_409d5a319aa2_55 ↔ matched check_409d5a319aa2_55 e :=
  branch_iff check_409d5a319aa2_55 e
example : tests check_409d5a319aa2_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
