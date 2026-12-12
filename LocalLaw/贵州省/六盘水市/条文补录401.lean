import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第十三条（节选）　城市公共供水管网覆盖范围内已建自备水取水设施的，应当限期关闭。
条件义务
-/
def check_e150380bf383_13 : Clause := .duty "城市公共供水管网覆盖范围内已建自备水取水设施的" "" "限期关闭"
theorem rule_e150380bf383_13 (f : Key → Fact) :
    evaluate check_e150380bf383_13 f = .opposed ↔ Opposed check_e150380bf383_13 f :=
  opposed_iff _ _
example : probes check_e150380bf383_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十四条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_d653614b330a_14 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_d653614b330a_14 (f : Key → Fact) :
    evaluate check_d653614b330a_14 f = .opposed ↔ Opposed check_d653614b330a_14 f :=
  opposed_iff _ _
example : probes check_d653614b330a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d653614b330a_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d653614b330a_26 (f : Key → Fact) :
    evaluate check_d653614b330a_26 f = .opposed ↔ Opposed check_d653614b330a_26 f :=
  opposed_iff _ _
example : probes check_d653614b330a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致的，应当提请主任会议决定。
条件义务
-/
def check_d653614b330a_37 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致的" "" "提请主任会议决定"
theorem rule_d653614b330a_37 (f : Key → Fact) :
    evaluate check_d653614b330a_37 f = .opposed ↔ Opposed check_d653614b330a_37 f :=
  opposed_iff _ _
example : probes check_d653614b330a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_d653614b330a_53 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_d653614b330a_53 (f : Key → Fact) :
    evaluate check_d653614b330a_53 f = .opposed ↔ Opposed check_d653614b330a_53 f :=
  opposed_iff _ _
example : probes check_d653614b330a_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第二十条（节选）　建设行政主管部门发现管廊建设单位竣工验收违反有关规定的，应当依法责令限期整改、重新组织竣工验收。
条件义务
-/
def check_370a73ff2613_20 : Clause := .duty "建设行政主管部门发现管廊建设单位竣工验收违反有关规定的" "" "依法责令限期整改、重新组织竣工验收"
theorem rule_370a73ff2613_20 (f : Key → Fact) :
    evaluate check_370a73ff2613_20 f = .opposed ↔ Opposed check_370a73ff2613_20 f :=
  opposed_iff _ _
example : probes check_370a73ff2613_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十九条（节选）　由人民政府负责对受损城市山体进行修复治理的，应当通过公开招投标或者政府采购方式委托第三方服务机构实施修复治理。
条件义务
-/
def check_32e302150251_19 : Clause := .duty "由人民政府负责对受损城市山体进行修复治理的" "" "通过公开招投标或者政府采购方式委托第三方服务机构实施修复治理"
theorem rule_32e302150251_19 (f : Key → Fact) :
    evaluate check_32e302150251_19 f = .opposed ↔ Opposed check_32e302150251_19 f :=
  opposed_iff _ _
example : probes check_32e302150251_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第十条（节选）　村（居）民委员会应当配合所在地乡（镇）人民政府、街道办事处及有关主管部门做好生活垃圾源头减量和分类投放工作，并鼓励其纳入村规民约和居民公约。
并列义务
-/
def check_df16c6745c49_10 : Clause := .both "村（居）民委员会" "配合所在地乡（镇）人民政府、街道办事处及有关主管部门做好生活垃圾源头减量和分类投放工作" "鼓励其纳入村规民约和居民公约"
theorem rule_df16c6745c49_10 (f : Key → Fact) :
    evaluate check_df16c6745c49_10 f = .opposed ↔ Opposed check_df16c6745c49_10 f :=
  opposed_iff _ _
example : probes check_df16c6745c49_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_df16c6745c49_17 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_df16c6745c49_17 (f : Key → Fact) :
    evaluate check_df16c6745c49_17 f = .opposed ↔ Opposed check_df16c6745c49_17 f :=
  opposed_iff _ _
example : probes check_df16c6745c49_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第三十八条（节选）　处理服务企业发现送处理的生活垃圾不符合分类标准的，应当要求收集、运输服务企业按照规定重新分拣。
条件义务
-/
def check_df16c6745c49_38 : Clause := .duty "处理服务企业发现送处理的生活垃圾不符合分类标准的" "" "要求收集、运输服务企业按照规定重新分拣"
theorem rule_df16c6745c49_38 (f : Key → Fact) :
    evaluate check_df16c6745c49_38 f = .opposed ↔ Opposed check_df16c6745c49_38 f :=
  opposed_iff _ _
example : probes check_df16c6745c49_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第七条（节选）　接到投诉、举报的有关部门应当依法处理，并将处理结果反馈投诉、举报人。
并列义务
-/
def check_1967c8443af3_7 : Clause := .both "接到投诉、举报的有关部门" "依法处理" "将处理结果反馈投诉、举报人"
theorem rule_1967c8443af3_7 (f : Key → Fact) :
    evaluate check_1967c8443af3_7 f = .opposed ↔ Opposed check_1967c8443af3_7 f :=
  opposed_iff _ _
example : probes check_1967c8443af3_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十六条（节选）　检验不合格的，公安机关交通管理部门不得核发检验合格标志。
条件禁止
-/
def check_1967c8443af3_16 : Clause := .ban "检验不合格的" "公安机关交通管理部门" "核发检验合格标志"
theorem rule_1967c8443af3_16 (f : Key → Fact) :
    evaluate check_1967c8443af3_16 f = .opposed ↔ Opposed check_1967c8443af3_16 f :=
  opposed_iff _ _
example : probes check_1967c8443af3_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第二十六条（节选）　有关单位应当及时进行调查核实，并依法、依规予以处理。
并列义务
-/
def check_772b33a82ed0_26 : Clause := .both "有关单位" "及时进行调查核实" "依法、依规予以处理"
theorem rule_772b33a82ed0_26 (f : Key → Fact) :
    evaluate check_772b33a82ed0_26 f = .opposed ↔ Opposed check_772b33a82ed0_26 f :=
  opposed_iff _ _
example : probes check_772b33a82ed0_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十五条（节选）　汛期影响防洪安全的，应当服从防汛指挥机构的紧急处理决定。
条件义务
-/
def check_39885dfe01e3_15 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛指挥机构的紧急处理决定"
theorem rule_39885dfe01e3_15 (f : Key → Fact) :
    evaluate check_39885dfe01e3_15 f = .opposed ↔ Opposed check_39885dfe01e3_15 f :=
  opposed_iff _ _
example : probes check_39885dfe01e3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第三十二条（节选）　不符合工程质量技术规范和标准的，应当在约定期限内整改合格后办理交接。
条件义务
-/
def check_39885dfe01e3_32 : Clause := .duty "不符合工程质量技术规范和标准的" "" "在约定期限内整改合格后办理交接"
theorem rule_39885dfe01e3_32 (f : Key → Fact) :
    evaluate check_39885dfe01e3_32 f = .opposed ↔ Opposed check_39885dfe01e3_32 f :=
  opposed_iff _ _
example : probes check_39885dfe01e3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第三十四条（节选）　因建设需要临时占用滨河绿地的，应当依法办理相关手续。
条件义务
-/
def check_39885dfe01e3_34 : Clause := .duty "因建设需要临时占用滨河绿地的" "" "依法办理相关手续"
theorem rule_39885dfe01e3_34 (f : Key → Fact) :
    evaluate check_39885dfe01e3_34 f = .opposed ↔ Opposed check_39885dfe01e3_34 f :=
  opposed_iff _ _
example : probes check_39885dfe01e3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第三十六条（节选）　携带宠物进入滨河绿地的，应当负责收集清理宠物粪便。
条件义务
-/
def check_39885dfe01e3_36 : Clause := .duty "携带宠物进入滨河绿地的" "" "负责收集清理宠物粪便"
theorem rule_39885dfe01e3_36 (f : Key → Fact) :
    evaluate check_39885dfe01e3_36 f = .opposed ↔ Opposed check_39885dfe01e3_36 f :=
  opposed_iff _ _
example : probes check_39885dfe01e3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第十四条（节选）　建设单位编制可行性研究报告、设计招标文件涉及海绵城市建设的，应当明确海绵城市建设要求和内容。
条件义务
-/
def check_e478f5c14a75_14 : Clause := .duty "建设单位编制可行性研究报告、设计招标文件涉及海绵城市建设的" "" "明确海绵城市建设要求和内容"
theorem rule_e478f5c14a75_14 (f : Key → Fact) :
    evaluate check_e478f5c14a75_14 f = .opposed ↔ Opposed check_e478f5c14a75_14 f :=
  opposed_iff _ _
example : probes check_e478f5c14a75_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第十九条（节选）　在集中式饮用水水源二级保护区和准保护区内存在家庭分散养殖畜禽的，县、乡级人民政府应当组织对畜禽粪便污水进行分户收集、集中处理利用。
条件义务
-/
def check_057b76f6d51c_19 : Clause := .duty "在集中式饮用水水源二级保护区和准保护区内存在家庭分散养殖畜禽的" "县、乡级人民政府" "组织对畜禽粪便污水进行分户收集、集中处理利用"
theorem rule_057b76f6d51c_19 (f : Key → Fact) :
    evaluate check_057b76f6d51c_19 f = .opposed ↔ Opposed check_057b76f6d51c_19 f :=
  opposed_iff _ _
example : probes check_057b76f6d51c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第二十一条（节选）　确需进入的，应当采取相应的安全防护措施后向相关部门申请办理通行手续。
条件义务
-/
def check_057b76f6d51c_21 : Clause := .duty "确需进入的" "" "采取相应的安全防护措施后向相关部门申请办理通行手续"
theorem rule_057b76f6d51c_21 (f : Key → Fact) :
    evaluate check_057b76f6d51c_21 f = .opposed ↔ Opposed check_057b76f6d51c_21 f :=
  opposed_iff _ _
example : probes check_057b76f6d51c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十三条（节选）　景区内已有建筑物、构筑物和其他设施与景区规划不符的，应当改造或者逐步迁出。
条件义务
-/
def check_d6174c76a2a0_13 : Clause := .duty "景区内已有建筑物、构筑物和其他设施与景区规划不符的" "" "改造或者逐步迁出"
theorem rule_d6174c76a2a0_13 (f : Key → Fact) :
    evaluate check_d6174c76a2a0_13 f = .opposed ↔ Opposed check_d6174c76a2a0_13 f :=
  opposed_iff _ _
example : probes check_d6174c76a2a0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十七条（节选）　因景观保护、利用需要取用地表水、地下水或者利用水体、水面的，应当依照有关法律、法规的规定办理。
条件义务
-/
def check_d6174c76a2a0_17 : Clause := .duty "因景观保护、利用需要取用地表水、地下水或者利用水体、水面的" "" "依照有关法律、法规的规定办理"
theorem rule_d6174c76a2a0_17 (f : Key → Fact) :
    evaluate check_d6174c76a2a0_17 f = .opposed ↔ Opposed check_d6174c76a2a0_17 f :=
  opposed_iff _ _
example : probes check_d6174c76a2a0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
