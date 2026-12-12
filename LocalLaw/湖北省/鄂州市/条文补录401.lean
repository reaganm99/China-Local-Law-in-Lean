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

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第三十八条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_0e62c40738f6_38 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_0e62c40738f6_38 (f : Key → Fact) :
    evaluate check_0e62c40738f6_38 f = .opposed ↔ Opposed check_0e62c40738f6_38 f :=
  opposed_iff _ _
example : probes check_0e62c40738f6_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十一条（节选）　法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_0e62c40738f6_61 : Clause := .duty "法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_0e62c40738f6_61 (f : Key → Fact) :
    evaluate check_0e62c40738f6_61 f = .opposed ↔ Opposed check_0e62c40738f6_61 f :=
  opposed_iff _ _
example : probes check_0e62c40738f6_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十三条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_0e62c40738f6_63 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_0e62c40738f6_63 (f : Key → Fact) :
    evaluate check_0e62c40738f6_63 f = .opposed ↔ Opposed check_0e62c40738f6_63 f :=
  opposed_iff _ _
example : probes check_0e62c40738f6_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十一条（节选）　以营利为目的在固定场所从事犬只养殖、销售等经营活动的，应当依法取得营业执照。
条件义务
-/
def check_ed78a2cbabdc_21 : Clause := .duty "以营利为目的在固定场所从事犬只养殖、销售等经营活动的" "" "依法取得营业执照"
theorem rule_ed78a2cbabdc_21 (f : Key → Fact) :
    evaluate check_ed78a2cbabdc_21 f = .opposed ↔ Opposed check_ed78a2cbabdc_21 f :=
  opposed_iff _ _
example : probes check_ed78a2cbabdc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第十九条（节选）　确需在上述时间段运输建筑垃圾的，应当经城市管理主管部门批准。
条件义务
-/
def check_e953b6735b21_19 : Clause := .duty "确需在上述时间段运输建筑垃圾的" "" "经城市管理主管部门批准"
theorem rule_e953b6735b21_19 (f : Key → Fact) :
    evaluate check_e953b6735b21_19 f = .opposed ↔ Opposed check_e953b6735b21_19 f :=
  opposed_iff _ _
example : probes check_e953b6735b21_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第二十一条（节选）　确需变更的，应当到原审批部门办理变更手续。
条件义务
-/
def check_4cf09c1a358b_21 : Clause := .duty "确需变更的" "" "到原审批部门办理变更手续"
theorem rule_4cf09c1a358b_21 (f : Key → Fact) :
    evaluate check_4cf09c1a358b_21 f = .opposed ↔ Opposed check_4cf09c1a358b_21 f :=
  opposed_iff _ _
example : probes check_4cf09c1a358b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第二十六条（节选）　国家机关、企业事业单位和社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为培训纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_abfb1bdaf2ed_26 : Clause := .both "国家机关、企业事业单位和社会组织" "将文明行为规范纳入本单位职业规范要求" "将文明行为培训纳入本单位入职培训、岗位培训内容"
theorem rule_abfb1bdaf2ed_26 (f : Key → Fact) :
    evaluate check_abfb1bdaf2ed_26 f = .opposed ↔ Opposed check_abfb1bdaf2ed_26 f :=
  opposed_iff _ _
example : probes check_abfb1bdaf2ed_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二十五条（节选）　河道两岸河口线之间的沙洲、岸坡、滩地等区域确需硬化的，应当按照长港河保护规划实施。
条件义务
-/
def check_749cfb72197b_25 : Clause := .duty "河道两岸河口线之间的沙洲、岸坡、滩地等区域确需硬化的" "" "按照长港河保护规划实施"
theorem rule_749cfb72197b_25 (f : Key → Fact) :
    evaluate check_749cfb72197b_25 f = .opposed ↔ Opposed check_749cfb72197b_25 f :=
  opposed_iff _ _
example : probes check_749cfb72197b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十三条（节选）　水行政、农业农村、生态环境等主管部门应当定期向社会通报涉河违法行为处置情况，并将严重违法信息录入社会信用信息管理平台。
并列义务
-/
def check_749cfb72197b_33 : Clause := .both "水行政、农业农村、生态环境等主管部门" "定期向社会通报涉河违法行为处置情况" "将严重违法信息录入社会信用信息管理平台"
theorem rule_749cfb72197b_33 (f : Key → Fact) :
    evaluate check_749cfb72197b_33 f = .opposed ↔ Opposed check_749cfb72197b_33 f :=
  opposed_iff _ _
example : probes check_749cfb72197b_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第十二条（节选）　举报、投诉事项经查证属实的，应当给予举报人、投诉人表彰和奖励。
条件义务
-/
def check_641d34ee6e63_12 : Clause := .duty "举报、投诉事项经查证属实的" "" "给予举报人、投诉人表彰和奖励"
theorem rule_641d34ee6e63_12 (f : Key → Fact) :
    evaluate check_641d34ee6e63_12 f = .opposed ↔ Opposed check_641d34ee6e63_12 f :=
  opposed_iff _ _
example : probes check_641d34ee6e63_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
