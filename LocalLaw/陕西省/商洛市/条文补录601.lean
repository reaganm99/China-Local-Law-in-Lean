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

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十七条（节选）　建设单位销售物业时，应当在物业销售场所公示物业服务区域内的物业共用部位、共用设施设备的相关信息，并作为物业买卖合同的附件。
条件下的两项义务
-/
def check_fce4f4cb8ec2_37 : Branch := ⟨.dd, "建设单位销售物业时", "", "在物业销售场所公示物业服务区域内的物业共用部位、共用设施设备的相关信息", "作为物业买卖合同的附件"⟩
theorem rule_fce4f4cb8ec2_37 (e) :
    evaluate check_fce4f4cb8ec2_37 e = .opposed ↔ Violated check_fce4f4cb8ec2_37 e :=
  conflict_iff _ _
example : tests check_fce4f4cb8ec2_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第五十九条（节选）　物业服务企业确需临时占用、挖掘道路、场地的，应当征得业主委员会或者物业管理委员会的同意。
分句条件义务
-/
def check_fce4f4cb8ec2_59 : Branch := ⟨.d, "物业服务企业确需临时占用、挖掘道路、场地的", "", "征得业主委员会或者物业管理委员会的同意", ""⟩
theorem rule_fce4f4cb8ec2_59 (e) :
    evaluate check_fce4f4cb8ec2_59 e = .opposed ↔ Violated check_fce4f4cb8ec2_59 e :=
  conflict_iff _ _
example : tests check_fce4f4cb8ec2_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十二条（节选）　物业服务区域内依法配建的人民防空工程平时用作停车位的，应当优先向业主出租，不得出售、附赠。
条件下的义务与禁止
-/
def check_fce4f4cb8ec2_62 : Branch := ⟨.db, "物业服务区域内依法配建的人民防空工程平时用作停车位的", "", "优先向业主出租", "出售、附赠"⟩
theorem rule_fce4f4cb8ec2_62 (e) :
    evaluate check_fce4f4cb8ec2_62 e = .opposed ↔ Violated check_fce4f4cb8ec2_62 e :=
  conflict_iff _ _
example : tests check_fce4f4cb8ec2_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第十八条（节选）　放弃饲养犬只的，应当将犬只妥善处置或者送至犬只收容救助机构；
分句条件义务
-/
def check_2c9f7054c36e_18 : Branch := ⟨.d, "放弃饲养犬只的", "", "将犬只妥善处置或者送至犬只收容救助机构", ""⟩
theorem rule_2c9f7054c36e_18 (e) :
    evaluate check_2c9f7054c36e_18 e = .opposed ↔ Violated check_2c9f7054c36e_18 e :=
  conflict_iff _ _
example : tests check_2c9f7054c36e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第十六条（节选）　饮水水源受到污染可能威胁供水安全的，生态环境部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮水供水单位和供水、卫生健康、水行政等有关部门；
条件下的两项义务
-/
def check_fa45f9e20bd7_16 : Branch := ⟨.dd, "饮水水源受到污染可能威胁供水安全的", "生态环境部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮水供水单位和供水、卫生健康、水行政等有关部门"⟩
theorem rule_fa45f9e20bd7_16 (e) :
    evaluate check_fa45f9e20bd7_16 e = .opposed ↔ Violated check_fa45f9e20bd7_16 e :=
  conflict_iff _ _
example : tests check_fa45f9e20bd7_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第四十四条（节选）　当事人要求听证的，市、县（区）水行政主管部门应当按照法律规定程序组织听证。
分句条件义务
-/
def check_fa45f9e20bd7_44 : Branch := ⟨.d, "当事人要求听证的", "市、县（区）水行政主管部门", "按照法律规定程序组织听证", ""⟩
theorem rule_fa45f9e20bd7_44 (e) :
    evaluate check_fa45f9e20bd7_44 e = .opposed ↔ Violated check_fa45f9e20bd7_44 e :=
  conflict_iff _ _
example : tests check_fa45f9e20bd7_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十六条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门接到举报的，应当及时处理并对举报人的相关信息予以保密；
分句条件义务
-/
def check_b5e6b62656eb_16 : Branch := ⟨.d, "生态环境主管部门和其他负有大气环境保护监督管理职责的部门接到举报的", "", "及时处理并对举报人的相关信息予以保密", ""⟩
theorem rule_b5e6b62656eb_16 (e) :
    evaluate check_b5e6b62656eb_16 e = .opposed ↔ Violated check_b5e6b62656eb_16 e :=
  conflict_iff _ _
example : tests check_b5e6b62656eb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十一条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_b5e6b62656eb_31 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_b5e6b62656eb_31 (e) :
    evaluate check_b5e6b62656eb_31 e = .opposed ↔ Violated check_b5e6b62656eb_31 e :=
  conflict_iff _ _
example : tests check_b5e6b62656eb_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十二条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_b5e6b62656eb_32 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_b5e6b62656eb_32 (e) :
    evaluate check_b5e6b62656eb_32 e = .opposed ↔ Violated check_b5e6b62656eb_32 e :=
  conflict_iff _ _
example : tests check_b5e6b62656eb_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十六条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_b5e6b62656eb_36 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_b5e6b62656eb_36 (e) :
    evaluate check_b5e6b62656eb_36 e = .opposed ↔ Violated check_b5e6b62656eb_36 e :=
  conflict_iff _ _
example : tests check_b5e6b62656eb_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十八条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_b5e6b62656eb_38 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_b5e6b62656eb_38 (e) :
    evaluate check_b5e6b62656eb_38 e = .opposed ↔ Violated check_b5e6b62656eb_38 e :=
  conflict_iff _ _
example : tests check_b5e6b62656eb_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第十二条（节选）　机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_230b6b215b5e_12 : Branch := ⟨.d, "机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_230b6b215b5e_12 (e) :
    evaluate check_230b6b215b5e_12 e = .opposed ↔ Violated check_230b6b215b5e_12 e :=
  conflict_iff _ _
example : tests check_230b6b215b5e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第三十二条（节选）　曝光不文明行为时，不得泄露国家秘密和商业秘密，不得侵犯他人隐私及其他合法权益。
条件下的两项禁止
-/
def check_230b6b215b5e_32 : Branch := ⟨.bb, "曝光不文明行为时", "", "泄露国家秘密和商业秘密", "侵犯他人隐私及其他合法权益"⟩
theorem rule_230b6b215b5e_32 (e) :
    evaluate check_230b6b215b5e_32 e = .opposed ↔ Violated check_230b6b215b5e_32 e :=
  conflict_iff _ _
example : tests check_230b6b215b5e_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十一条（节选）　不能恢复的，应当在同一地块或者项目内新建效果不低于原有同类功能的海绵城市设施，且不得新增不透水硬化地面。
条件下的义务与禁止
-/
def check_1b6df95c55ff_21 : Branch := ⟨.db, "不能恢复的", "", "在同一地块或者项目内新建效果不低于原有同类功能的海绵城市设施", "新增不透水硬化地面"⟩
theorem rule_1b6df95c55ff_21 (e) :
    evaluate check_1b6df95c55ff_21 e = .opposed ↔ Violated check_1b6df95c55ff_21 e :=
  conflict_iff _ _
example : tests check_1b6df95c55ff_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第十四条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_9c05a0e62d30_14 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_9c05a0e62d30_14 (e) :
    evaluate check_9c05a0e62d30_14 e = .opposed ↔ Violated check_9c05a0e62d30_14 e :=
  conflict_iff _ _
example : tests check_9c05a0e62d30_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
