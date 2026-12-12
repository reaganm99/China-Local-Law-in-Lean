import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十三条（节选）　符合不良信息修复条件的，公共信用信息提供单位应当作出信用修复决定，并通知有关公共信用工作机构及时依法修复，
并列行为核对
-/
def check_9fe79acee7f5_23 : Rule := ⟨"符合不良信息修复条件的，公共信用信息提供单位", "作出信用修复决定", .none, "通知有关公共信用工作机构及时依法修复"⟩
theorem rule_9fe79acee7f5_23 (e : Evidence) :
    review check_9fe79acee7f5_23 e = .met ↔ fulfilled check_9fe79acee7f5_23 e :=
  met_iff check_9fe79acee7f5_23 e
example : tests check_9fe79acee7f5_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十五条（节选）　人员较为密集的全民健身场馆应当配备自动体外除颤仪（器）等应急救护器具设备，并做好人员培训和设备维护工作。
并列行为核对
-/
def check_3a8e44e9d056_15 : Rule := ⟨"人员较为密集的全民健身场馆", "配备自动体外除颤仪（器）等应急救护器具设备", .none, "做好人员培训和设备维护工作"⟩
theorem rule_3a8e44e9d056_15 (e : Evidence) :
    review check_3a8e44e9d056_15 e = .met ↔ fulfilled check_3a8e44e9d056_15 e :=
  met_iff check_3a8e44e9d056_15 e
example : tests check_3a8e44e9d056_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第三十条（节选）　看守所、戒毒场所和社区矫正机构应当为羁押人员、戒毒人员和社区矫正对象提供阅读资源,组织开展阅读活动,并提供指导。
并列行为核对
-/
def check_880459fb8959_30 : Rule := ⟨"看守所、戒毒场所和社区矫正机构", "为羁押人员、戒毒人员和社区矫正对象提供阅读资源,组织开展阅读活动,", .none, "提供指导"⟩
theorem rule_880459fb8959_30 (e : Evidence) :
    review check_880459fb8959_30 e = .met ↔ fulfilled check_880459fb8959_30 e :=
  met_iff check_880459fb8959_30 e
example : tests check_880459fb8959_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第二十五条（节选）　城镇桥梁应当按照有关标准设置限载、限速、限高、限宽、助航、防撞等交通标志和桥铭牌，并设置市政设施养护责任牌。
并列行为核对
-/
def check_dc034aa30139_25 : Rule := ⟨"城镇桥梁", "按照有关标准设置限载、限速、限高、限宽、助航、防撞等交通标志和桥铭牌", .none, "设置市政设施养护责任牌"⟩
theorem rule_dc034aa30139_25 (e : Evidence) :
    review check_dc034aa30139_25 e = .met ↔ fulfilled check_dc034aa30139_25 e :=
  met_iff check_dc034aa30139_25 e
example : tests check_dc034aa30139_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十九条（节选）　市、县（市、区）发展改革主管部门应当综合利用气候资源调查、区划成果，统筹规划并鼓励支持太阳能、风能的合理利用，
并列行为核对
-/
def check_a4f1dc7cdb2e_19 : Rule := ⟨"市、县（市、区）发展改革主管部门", "综合利用气候资源调查、区划成果，统筹规划", .none, "鼓励支持太阳能、风能的合理利用"⟩
theorem rule_a4f1dc7cdb2e_19 (e : Evidence) :
    review check_a4f1dc7cdb2e_19 e = .met ↔ fulfilled check_a4f1dc7cdb2e_19 e :=
  met_iff check_a4f1dc7cdb2e_19 e
example : tests check_a4f1dc7cdb2e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第三条（节选）　泰顺县人民政府应当编制泰顺廊桥保护名录并向社会公布。
并列公开核对
-/
def check_b8aa228f2dde_3 : Rule := ⟨"泰顺县人民政府", "编制泰顺廊桥保护名录", .audience "向社会", "公布"⟩
theorem rule_b8aa228f2dde_3 (e : Evidence) :
    review check_b8aa228f2dde_3 e = .met ↔ fulfilled check_b8aa228f2dde_3 e :=
  met_iff check_b8aa228f2dde_3 e
example : tests check_b8aa228f2dde_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
