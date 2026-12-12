import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二十三条（节选）　无法解决的，应当向企业作出书面说明，保障企业合法合理诉求及时得到解决。
分句条件义务
-/
def check_d43d648e1cc1_23 : Branch := ⟨.d, "无法解决的", "", "向企业作出书面说明，保障企业合法合理诉求及时得到解决", ""⟩
theorem rule_d43d648e1cc1_23 (e) :
    evaluate check_d43d648e1cc1_23 e = .opposed ↔ Violated check_d43d648e1cc1_23 e :=
  conflict_iff _ _
example : tests check_d43d648e1cc1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十条（节选）　因经济社会发展确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_fde7b61664bb_10 : Branch := ⟨.d, "因经济社会发展确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_fde7b61664bb_10 (e) :
    evaluate check_fde7b61664bb_10 e = .opposed ↔ Violated check_fde7b61664bb_10 e :=
  conflict_iff _ _
example : tests check_fde7b61664bb_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十四条（节选）　委托处置的，污水集中处理设施维护运营单位、污泥运输单位和污泥接收单位应当建立污泥转运联单制度。
分句条件义务
-/
def check_fde7b61664bb_24 : Branch := ⟨.d, "委托处置的", "污水集中处理设施维护运营单位、污泥运输单位和污泥接收单位", "建立污泥转运联单制度", ""⟩
theorem rule_fde7b61664bb_24 (e) :
    evaluate check_fde7b61664bb_24 e = .opposed ↔ Violated check_fde7b61664bb_24 e :=
  conflict_iff _ _
example : tests check_fde7b61664bb_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十六条（节选）　确实不能建设的，应当保障行人安全顺畅通行。
分句条件义务
-/
def check_489506208185_16 : Branch := ⟨.d, "确实不能建设的", "", "保障行人安全顺畅通行", ""⟩
theorem rule_489506208185_16 (e) :
    evaluate check_489506208185_16 e = .opposed ↔ Violated check_489506208185_16 e :=
  conflict_iff _ _
example : tests check_489506208185_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十七条（节选）　设有港湾式停靠站台的，应当顺次进入港湾停靠；
分句条件义务
-/
def check_489506208185_27 : Branch := ⟨.d, "设有港湾式停靠站台的", "", "顺次进入港湾停靠", ""⟩
theorem rule_489506208185_27 (e) :
    evaluate check_489506208185_27 e = .opposed ↔ Violated check_489506208185_27 e :=
  conflict_iff _ _
example : tests check_489506208185_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十六条（节选）　对反映集中的意见不予采纳的，应当予以回应。
分句条件义务
-/
def check_489506208185_36 : Branch := ⟨.d, "对反映集中的意见不予采纳的", "", "予以回应", ""⟩
theorem rule_489506208185_36 (e) :
    evaluate check_489506208185_36 e = .opposed ↔ Violated check_489506208185_36 e :=
  conflict_iff _ _
example : tests check_489506208185_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十七条（节选）　造成自然人、法人或者其他组织的人身和财产损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_489506208185_57 : Branch := ⟨.d, "造成自然人、法人或者其他组织的人身和财产损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_489506208185_57 (e) :
    evaluate check_489506208185_57 e = .opposed ↔ Violated check_489506208185_57 e :=
  conflict_iff _ _
example : tests check_489506208185_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第十一条（节选）　城市饮用水水源保护区经依法批准后，市、县级人民政府应当向社会公告保护区名称和范围，并对饮用水水源保护范围实行目录化管理。
条件下的两项义务
-/
def check_c5f5dd99b720_11 : Branch := ⟨.dd, "城市饮用水水源保护区经依法批准后", "市、县级人民政府", "向社会公告保护区名称和范围", "对饮用水水源保护范围实行目录化管理"⟩
theorem rule_c5f5dd99b720_11 (e) :
    evaluate check_c5f5dd99b720_11 e = .opposed ↔ Violated check_c5f5dd99b720_11 e :=
  conflict_iff _ _
example : tests check_c5f5dd99b720_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第十条（节选）　任何单位和个人不得擅自移动、拆除、闲置扬尘污染在线监测和视频监控设备，不得篡改或者人为操纵、影响监测监控数据。
两项禁止
-/
def check_8e7a61b3b04c_10 : Branch := ⟨.bb, "", "任何单位和个人", "擅自移动、拆除、闲置扬尘污染在线监测和视频监控设备", "篡改或者人为操纵、影响监测监控数据"⟩
theorem rule_8e7a61b3b04c_10 (e) :
    evaluate check_8e7a61b3b04c_10 e = .opposed ↔ Violated check_8e7a61b3b04c_10 e :=
  conflict_iff _ _
example : tests check_8e7a61b3b04c_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三十三条（节选）　超过三个月的，应当进行绿化、铺装。
分句条件义务
-/
def check_8e7a61b3b04c_33 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装", ""⟩
theorem rule_8e7a61b3b04c_33 (e) :
    evaluate check_8e7a61b3b04c_33 e = .opposed ↔ Violated check_8e7a61b3b04c_33 e :=
  conflict_iff _ _
example : tests check_8e7a61b3b04c_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第六条（节选）　受理部门应当及时依法处理和答复，不得泄露举报人、投诉人、意见建议人的身份信息以及可能对其产生不利影响的其他信息。
义务与禁止
-/
def check_fcefaa2f431f_6 : Branch := ⟨.db, "", "受理部门", "及时依法处理和答复", "泄露举报人、投诉人、意见建议人的身份信息以及可能对其产生不利影响的其他信息"⟩
theorem rule_fcefaa2f431f_6 (e) :
    evaluate check_fcefaa2f431f_6 e = .opposed ↔ Violated check_fcefaa2f431f_6 e :=
  conflict_iff _ _
example : tests check_fcefaa2f431f_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第十条（节选）　对不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_7226f18ca2a7_10 : Branch := ⟨.d, "对不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_7226f18ca2a7_10 (e) :
    evaluate check_7226f18ca2a7_10 e = .opposed ↔ Violated check_7226f18ca2a7_10 e :=
  conflict_iff _ _
example : tests check_7226f18ca2a7_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十六条（节选）　不可移动红军文物已经全部毁坏的，应当实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_05d6aa0fa83f_26 : Branch := ⟨.db, "不可移动红军文物已经全部毁坏的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_05d6aa0fa83f_26 (e) :
    evaluate check_05d6aa0fa83f_26 e = .opposed ↔ Violated check_05d6aa0fa83f_26 e :=
  conflict_iff _ _
example : tests check_05d6aa0fa83f_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十一条（节选）　当发生地质灾害或者存在地质灾害隐患及不可移动红军文物时，市、县级人民政府自然资源和规划行政主管部门应当及时会同文物行政主管部门、应急管理部门进行勘查、治理；
分句条件义务
-/
def check_05d6aa0fa83f_31 : Branch := ⟨.d, "当发生地质灾害或者存在地质灾害隐患及不可移动红军文物时", "市、县级人民政府自然资源和规划行政主管部门", "及时会同文物行政主管部门、应急管理部门进行勘查、治理", ""⟩
theorem rule_05d6aa0fa83f_31 (e) :
    evaluate check_05d6aa0fa83f_31 e = .opposed ↔ Violated check_05d6aa0fa83f_31 e :=
  conflict_iff _ _
example : tests check_05d6aa0fa83f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十三条（节选）　作其他用途的，应当依法报请批准。
分句条件义务
-/
def check_05d6aa0fa83f_43 : Branch := ⟨.d, "作其他用途的", "", "依法报请批准", ""⟩
theorem rule_05d6aa0fa83f_43 (e) :
    evaluate check_05d6aa0fa83f_43 e = .opposed ↔ Violated check_05d6aa0fa83f_43 e :=
  conflict_iff _ _
example : tests check_05d6aa0fa83f_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
