import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第五条（节选）　市、县（区）人民政府文体旅游主管部门负责本行政区域内乡村旅游发展的指导、协调、监督、管理等工作。
直接负责事项
-/
def check_63da0db82e1a_5 : Rule := ⟨.direct, "市、县（区）人民政府文体旅游主管部门", "本行政区域内乡村旅游发展的指导、协调、监督、管理等工作"⟩
theorem rule_63da0db82e1a_5 (x : Record) :
    assess check_63da0db82e1a_5 x = .missing ↔
      x.inScope check_63da0db82e1a_5.office check_63da0db82e1a_5.matter = .yes ∧
      allocation check_63da0db82e1a_5 x = .yes ∧ x.performed check_63da0db82e1a_5.office check_63da0db82e1a_5.matter = .no :=
  missing_iff _ _
example : tests check_63da0db82e1a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第五条（节选）　应急管理部门负责组织、指导、协调地质灾害应急准备和应急救援等工作。
直接负责事项
-/
def check_90613f378254_5 : Rule := ⟨.direct, "应急管理部门", "组织、指导、协调地质灾害应急准备和应急救援等工作"⟩
theorem rule_90613f378254_5 (x : Record) :
    assess check_90613f378254_5 x = .missing ↔
      x.inScope check_90613f378254_5.office check_90613f378254_5.matter = .yes ∧
      allocation check_90613f378254_5 x = .yes ∧ x.performed check_90613f378254_5.office check_90613f378254_5.matter = .no :=
  missing_iff _ _
example : tests check_90613f378254_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第五条（节选）　市人民政府负责组织领导、统筹协调管廊规划、建设和管理相关工作。
直接负责事项
-/
def check_b49acdd4bc7e_5 : Rule := ⟨.direct, "市人民政府", "组织领导、统筹协调管廊规划、建设和管理相关工作"⟩
theorem rule_b49acdd4bc7e_5 (x : Record) :
    assess check_b49acdd4bc7e_5 x = .missing ↔
      x.inScope check_b49acdd4bc7e_5.office check_b49acdd4bc7e_5.matter = .yes ∧
      allocation check_b49acdd4bc7e_5 x = .yes ∧ x.performed check_b49acdd4bc7e_5.office check_b49acdd4bc7e_5.matter = .no :=
  missing_iff _ _
example : tests check_b49acdd4bc7e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第三十二条（节选）　市住房和城乡建设行政主管部门负责管廊档案的收集、保管、运用等日常管理。
直接负责事项
-/
def check_b49acdd4bc7e_32 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "管廊档案的收集、保管、运用等日常管理"⟩
theorem rule_b49acdd4bc7e_32 (x : Record) :
    assess check_b49acdd4bc7e_32 x = .missing ↔
      x.inScope check_b49acdd4bc7e_32.office check_b49acdd4bc7e_32.matter = .yes ∧
      allocation check_b49acdd4bc7e_32 x = .yes ∧ x.performed check_b49acdd4bc7e_32.office check_b49acdd4bc7e_32.matter = .no :=
  missing_iff _ _
example : tests check_b49acdd4bc7e_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第六条（节选）　市民政部门负责全市移风易俗促进工作的监督管理。
直接负责事项
-/
def check_80f7b6d93112_6 : Rule := ⟨.direct, "市民政部门", "全市移风易俗促进工作的监督管理"⟩
theorem rule_80f7b6d93112_6 (x : Record) :
    assess check_80f7b6d93112_6 x = .missing ↔
      x.inScope check_80f7b6d93112_6.office check_80f7b6d93112_6.matter = .yes ∧
      allocation check_80f7b6d93112_6 x = .yes ∧ x.performed check_80f7b6d93112_6.office check_80f7b6d93112_6.matter = .no :=
  missing_iff _ _
example : tests check_80f7b6d93112_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第五条（节选）　市人民政府负责全市绿色宜居城市建设工作。
直接负责事项
-/
def check_bb8826a2bb84_5 : Rule := ⟨.direct, "市人民政府", "全市绿色宜居城市建设工作"⟩
theorem rule_bb8826a2bb84_5 (x : Record) :
    assess check_bb8826a2bb84_5 x = .missing ↔
      x.inScope check_bb8826a2bb84_5.office check_bb8826a2bb84_5.matter = .yes ∧
      allocation check_bb8826a2bb84_5 x = .yes ∧ x.performed check_bb8826a2bb84_5.office check_bb8826a2bb84_5.matter = .no :=
  missing_iff _ _
example : tests check_bb8826a2bb84_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四条（节选）　县（区）人民政府负责本行政区域内美丽乡村建设工作。
直接负责事项
-/
def check_8935f8495fab_4 : Rule := ⟨.direct, "县（区）人民政府", "本行政区域内美丽乡村建设工作"⟩
theorem rule_8935f8495fab_4 (x : Record) :
    assess check_8935f8495fab_4 x = .missing ↔
      x.inScope check_8935f8495fab_4.office check_8935f8495fab_4.matter = .yes ∧
      allocation check_8935f8495fab_4 x = .yes ∧ x.performed check_8935f8495fab_4.office check_8935f8495fab_4.matter = .no :=
  missing_iff _ _
example : tests check_8935f8495fab_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
