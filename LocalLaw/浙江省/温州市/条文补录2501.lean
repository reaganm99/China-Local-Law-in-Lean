import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第五条（节选）　市、县（市、区）人民政府应当充分发挥国土空间规划引领作用，
办理程度核对
-/
def check_9fe79acee7f5_5 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "发挥国土空间规划引领作用"⟩
theorem rule_9fe79acee7f5_5 (e : Evidence) :
    review check_9fe79acee7f5_5 e = .met ↔ fulfilled check_9fe79acee7f5_5 e :=
  met_iff check_9fe79acee7f5_5 e
example : tests check_9fe79acee7f5_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关法规草案起草工作。
行动时效性核对
-/
def check_e2036c93dbaf_10 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关法规草案起草工作"⟩
theorem rule_e2036c93dbaf_10 (e : Evidence) :
    review check_e2036c93dbaf_10 e = .met ↔ fulfilled check_e2036c93dbaf_10 e :=
  met_iff check_e2036c93dbaf_10 e
example : tests check_e2036c93dbaf_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第四十条（节选）　化粪池应当按照清掏周期的设计要求进行清掏，
行动与明示依据核对
-/
def check_82ed56df4de1_40 : Rule := ⟨"化粪池", .reference, "按照清掏周期的设计要求", "进行清掏"⟩
theorem rule_82ed56df4de1_40 (e : Evidence) :
    review check_82ed56df4de1_40 e = .met ↔ fulfilled check_82ed56df4de1_40 e :=
  met_iff check_82ed56df4de1_40 e
example : tests check_82ed56df4de1_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第四十一条（节选）　建设工程的施工现场和建筑垃圾消纳场所、中转场所应当按照规定设置遮挡围墙和车辆清洗设施，
行动与明示依据核对
-/
def check_82ed56df4de1_41 : Rule := ⟨"建设工程的施工现场和建筑垃圾消纳场所、中转场所", .reference, "按照规定", "设置遮挡围墙和车辆清洗设施"⟩
theorem rule_82ed56df4de1_41 (e : Evidence) :
    review check_82ed56df4de1_41 e = .met ↔ fulfilled check_82ed56df4de1_41 e :=
  met_iff check_82ed56df4de1_41 e
example : tests check_82ed56df4de1_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第九条（节选）　旧城区改建应当合理利用既有市政设施。
办理程度核对
-/
def check_dc034aa30139_9 : Rule := ⟨"旧城区改建", .quality, "合理", "利用既有市政设施"⟩
theorem rule_dc034aa30139_9 (e : Evidence) :
    review check_dc034aa30139_9 e = .met ↔ fulfilled check_dc034aa30139_9 e :=
  met_iff check_dc034aa30139_9 e
example : tests check_dc034aa30139_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第二十五条（节选）　精神文明建设工作指导机构、有关单位应当积极开展文明行为宣传教育活动，
办理程度核对
-/
def check_32d176ff7408_25 : Rule := ⟨"精神文明建设工作指导机构、有关单位", .quality, "积极", "开展文明行为宣传教育活动"⟩
theorem rule_32d176ff7408_25 (e : Evidence) :
    review check_32d176ff7408_25 e = .met ↔ fulfilled check_32d176ff7408_25 e :=
  met_iff check_32d176ff7408_25 e
example : tests check_32d176ff7408_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十三条（节选）　对危害泰顺廊桥安全、污染泰顺廊桥及其环境、破坏泰顺廊桥历史风貌的已建设施、建筑物、构筑物，泰顺县人民政府应当依法予以治理。
行动合法性核对
-/
def check_b8aa228f2dde_13 : Rule := ⟨"对危害泰顺廊桥安全、污染泰顺廊桥及其环境、破坏泰顺廊桥历史风貌的已建设施、建筑物、构筑物，泰顺县人民政府", .lawful, "依法", "予以治理"⟩
theorem rule_b8aa228f2dde_13 (e : Evidence) :
    review check_b8aa228f2dde_13 e = .met ↔ fulfilled check_b8aa228f2dde_13 e :=
  met_iff check_b8aa228f2dde_13 e
example : tests check_b8aa228f2dde_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第八条（节选）　市、县（市、区）物业管理主管部门和相关行政管理部门，应当按照各自职责受理对物业管理活动的投诉、举报，
行动与明示依据核对
-/
def check_a02c5e47175c_8 : Rule := ⟨"市、县（市、区）物业管理主管部门和相关行政管理部门，", .reference, "按照各自职责", "受理对物业管理活动的投诉、举报"⟩
theorem rule_a02c5e47175c_8 (e : Evidence) :
    review check_a02c5e47175c_8 e = .met ↔ fulfilled check_a02c5e47175c_8 e :=
  met_iff check_a02c5e47175c_8 e
example : tests check_a02c5e47175c_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第十一条（节选）　生态环境服务机构提供污染防治服务，应当规范使用符合污染防治需求的治理技术和设施设备，
办理程度核对
-/
def check_ab14418ded0d_11 : Rule := ⟨"生态环境服务机构提供污染防治服务，", .quality, "规范", "使用符合污染防治需求的治理技术和设施设备"⟩
theorem rule_ab14418ded0d_11 (e : Evidence) :
    review check_ab14418ded0d_11 e = .met ↔ fulfilled check_ab14418ded0d_11 e :=
  met_iff check_ab14418ded0d_11 e
example : tests check_ab14418ded0d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
