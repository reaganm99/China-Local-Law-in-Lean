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

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十七条（节选）　没有采纳的，应当向有关专门委员会反馈。
分句条件义务
-/
def check_5d22049e413e_47 : Branch := ⟨.d, "没有采纳的", "", "向有关专门委员会反馈", ""⟩
theorem rule_5d22049e413e_47 (e) :
    evaluate check_5d22049e413e_47 e = .opposed ↔ Violated check_5d22049e413e_47 e :=
  conflict_iff _ _
example : tests check_5d22049e413e_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第八条（节选）　确需占用或者改变用途的，应当依法办理审批手续。
分句条件义务
-/
def check_f36863c622a0_8 : Branch := ⟨.d, "确需占用或者改变用途的", "", "依法办理审批手续", ""⟩
theorem rule_f36863c622a0_8 (e) :
    evaluate check_f36863c622a0_8 e = .opposed ↔ Violated check_f36863c622a0_8 e :=
  conflict_iff _ _
example : tests check_f36863c622a0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十六条（节选）　抢修后，现场人员应当在抢修单上签字，并共同做好用户财产安全保障工作。
条件下的两项义务
-/
def check_f36863c622a0_16 : Branch := ⟨.dd, "抢修后", "现场人员", "在抢修单上签字", "共同做好用户财产安全保障工作"⟩
theorem rule_f36863c622a0_16 (e) :
    evaluate check_f36863c622a0_16 e = .opposed ↔ Violated check_f36863c622a0_16 e :=
  conflict_iff _ _
example : tests check_f36863c622a0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第三十四条（节选）　供热单位应当按照供热许可证规定的范围供热，不得擅自转让供热许可证。
义务与禁止
-/
def check_f36863c622a0_34 : Branch := ⟨.db, "", "供热单位", "按照供热许可证规定的范围供热", "擅自转让供热许可证"⟩
theorem rule_f36863c622a0_34 (e) :
    evaluate check_f36863c622a0_34 e = .opposed ↔ Violated check_f36863c622a0_34 e :=
  conflict_iff _ _
example : tests check_f36863c622a0_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第三十七条（节选）　实施应急接管的，应当听取被接管方的陈述与申辩，并在其供热范围内公告。
条件下的两项义务
-/
def check_f36863c622a0_37 : Branch := ⟨.dd, "实施应急接管的", "", "听取被接管方的陈述与申辩", "在其供热范围内公告"⟩
theorem rule_f36863c622a0_37 (e) :
    evaluate check_f36863c622a0_37 e = .opposed ↔ Violated check_f36863c622a0_37 e :=
  conflict_iff _ _
example : tests check_f36863c622a0_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第三十九条（节选）　在作出决定后，应当通过新闻媒体向社会公布定价决定，并说明对听证会各方面主要意见采纳情况及其理由。
条件下的两项义务
-/
def check_f36863c622a0_39 : Branch := ⟨.dd, "在作出决定后", "", "通过新闻媒体向社会公布定价决定", "说明对听证会各方面主要意见采纳情况及其理由"⟩
theorem rule_f36863c622a0_39 (e) :
    evaluate check_f36863c622a0_39 e = .opposed ↔ Violated check_f36863c622a0_39 e :=
  conflict_iff _ _
example : tests check_f36863c622a0_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十五条（节选）　井盖出现破损、移位或者丢失的，产权单位或者管理维护单位应当立即补缺、修复或者采取有效的安全防护措施；
分句条件义务
-/
def check_91534527b6ac_15 : Branch := ⟨.d, "井盖出现破损、移位或者丢失的", "产权单位或者管理维护单位", "立即补缺、修复或者采取有效的安全防护措施", ""⟩
theorem rule_91534527b6ac_15 (e) :
    evaluate check_91534527b6ac_15 e = .opposed ↔ Violated check_91534527b6ac_15 e :=
  conflict_iff _ _
example : tests check_91534527b6ac_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十六条（节选）　确有必要关闭、闲置或者拆除的，应当经市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_91534527b6ac_26 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_91534527b6ac_26 (e) :
    evaluate check_91534527b6ac_26 e = .opposed ↔ Violated check_91534527b6ac_26 e :=
  conflict_iff _ _
example : tests check_91534527b6ac_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十五条（节选）　饲养信鸽的，应当遵守体育主管部门的有关规定，并采取措施防止影响市容和环境卫生。
条件下的两项义务
-/
def check_91534527b6ac_35 : Branch := ⟨.dd, "饲养信鸽的", "", "遵守体育主管部门的有关规定", "采取措施防止影响市容和环境卫生"⟩
theorem rule_91534527b6ac_35 (e) :
    evaluate check_91534527b6ac_35 e = .opposed ↔ Violated check_91534527b6ac_35 e :=
  conflict_iff _ _
example : tests check_91534527b6ac_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十七条（节选）　当事人不在场的，环境卫生主管部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_91534527b6ac_37 : Branch := ⟨.dd, "当事人不在场的", "环境卫生主管部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_91534527b6ac_37 (e) :
    evaluate check_91534527b6ac_37 e = .opposed ↔ Violated check_91534527b6ac_37 e :=
  conflict_iff _ _
example : tests check_91534527b6ac_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第四十条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_91534527b6ac_40 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_91534527b6ac_40 (e) :
    evaluate check_91534527b6ac_40 e = .opposed ↔ Violated check_91534527b6ac_40 e :=
  conflict_iff _ _
example : tests check_91534527b6ac_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第九条（节选）　确需变更的，应当报原审批机关批准，并向社会公布。
条件下的两项义务
-/
def check_5ddcb8b48d9d_9 : Branch := ⟨.dd, "确需变更的", "", "报原审批机关批准", "向社会公布"⟩
theorem rule_5ddcb8b48d9d_9 (e) :
    evaluate check_5ddcb8b48d9d_9 e = .opposed ↔ Violated check_5ddcb8b48d9d_9 e :=
  conflict_iff _ _
example : tests check_5ddcb8b48d9d_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第二十四条（节选）　业主要求承租的，建设单位不得拒绝。
分句条件禁止
-/
def check_5ddcb8b48d9d_24 : Branch := ⟨.b, "业主要求承租的", "建设单位", "拒绝", ""⟩
theorem rule_5ddcb8b48d9d_24 (e) :
    evaluate check_5ddcb8b48d9d_24 e = .opposed ↔ Violated check_5ddcb8b48d9d_24 e :=
  conflict_iff _ _
example : tests check_5ddcb8b48d9d_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第二十五条（节选）　对违法占用消防通道停车的，停车场经营者或者管理者应当予以劝阻或者制止；
分句条件义务
-/
def check_5ddcb8b48d9d_25 : Branch := ⟨.d, "对违法占用消防通道停车的", "停车场经营者或者管理者", "予以劝阻或者制止", ""⟩
theorem rule_5ddcb8b48d9d_25 (e) :
    evaluate check_5ddcb8b48d9d_25 e = .opposed ↔ Violated check_5ddcb8b48d9d_25 e :=
  conflict_iff _ _
example : tests check_5ddcb8b48d9d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第二十三条（节选）　海洋渔业船舶所有者和经营者不得利用海洋渔业船舶从事偷渡、走私等违法犯罪活动，不得为他人偷渡、走私等违法犯罪活动提供船舶。
两项禁止
-/
def check_2a5e490a7b2b_23 : Branch := ⟨.bb, "", "海洋渔业船舶所有者和经营者", "利用海洋渔业船舶从事偷渡、走私等违法犯罪活动", "为他人偷渡、走私等违法犯罪活动提供船舶"⟩
theorem rule_2a5e490a7b2b_23 (e) :
    evaluate check_2a5e490a7b2b_23 e = .opposed ↔ Violated check_2a5e490a7b2b_23 e :=
  conflict_iff _ _
example : tests check_2a5e490a7b2b_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十六条（节选）　投放人拒不改正的，管理责任人应当拒绝其投放，并及时报告环境卫生主管部门处理。
条件下的两项义务
-/
def check_9309fe406a6e_26 : Branch := ⟨.dd, "投放人拒不改正的", "管理责任人", "拒绝其投放", "及时报告环境卫生主管部门处理"⟩
theorem rule_9309fe406a6e_26 (e) :
    evaluate check_9309fe406a6e_26 e = .opposed ↔ Violated check_9309fe406a6e_26 e :=
  conflict_iff _ _
example : tests check_9309fe406a6e_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十七条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地设区的市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_9309fe406a6e_27 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地设区的市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_9309fe406a6e_27 (e) :
    evaluate check_9309fe406a6e_27 e = .opposed ↔ Violated check_9309fe406a6e_27 e :=
  conflict_iff _ _
example : tests check_9309fe406a6e_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第三十四条（节选）　生活垃圾分类收集、运输单位发现分类收集、运输区域交付的生活垃圾不符合分类标准的，应当要求予以改正；
分句条件义务
-/
def check_9309fe406a6e_34 : Branch := ⟨.d, "生活垃圾分类收集、运输单位发现分类收集、运输区域交付的生活垃圾不符合分类标准的", "", "要求予以改正", ""⟩
theorem rule_9309fe406a6e_34 (e) :
    evaluate check_9309fe406a6e_34 e = .opposed ↔ Violated check_9309fe406a6e_34 e :=
  conflict_iff _ _
example : tests check_9309fe406a6e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第四十四条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_9309fe406a6e_44 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_9309fe406a6e_44 (e) :
    evaluate check_9309fe406a6e_44 e = .opposed ↔ Violated check_9309fe406a6e_44 e :=
  conflict_iff _ _
example : tests check_9309fe406a6e_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十七条（节选）　未依法取得排污许可证的，不得排放废弃物。
分句条件禁止
-/
def check_52fbd9d273eb_17 : Branch := ⟨.b, "未依法取得排污许可证的", "", "排放废弃物", ""⟩
theorem rule_52fbd9d273eb_17 (e) :
    evaluate check_52fbd9d273eb_17 e = .opposed ↔ Violated check_52fbd9d273eb_17 e :=
  conflict_iff _ _
example : tests check_52fbd9d273eb_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第五条（节选）　需要多单位联合处理的，应当及时协调有关单位；
分句条件义务
-/
def check_b237cb2ebe48_5 : Branch := ⟨.d, "需要多单位联合处理的", "", "及时协调有关单位", ""⟩
theorem rule_b237cb2ebe48_5 (e) :
    evaluate check_b237cb2ebe48_5 e = .opposed ↔ Violated check_b237cb2ebe48_5 e :=
  conflict_iff _ _
example : tests check_b237cb2ebe48_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
