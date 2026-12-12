import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第七条（节选）　在本市从事餐厨垃圾处置服务的企业，应当依照本规定取得餐厨垃圾处置特许经营权并取得餐厨垃圾处置服务行政许可。
并列行为核对
-/
def check_fcd175a53953_7 : Rule := ⟨"在本市从事餐厨垃圾处置服务的企业，", "依照本规定取得餐厨垃圾处置特许经营权", .none, "取得餐厨垃圾处置服务行政许可"⟩
theorem rule_fcd175a53953_7 (e : Evidence) :
    review check_fcd175a53953_7 e = .met ↔ fulfilled check_fcd175a53953_7 e :=
  met_iff check_fcd175a53953_7 e
example : tests check_fcd175a53953_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第九条（节选）　市环境卫生主管部门根据经审定的餐厨垃圾收运、处置项目特许经营实施方案，应当通过招标等竞争方式选定特许经营者，并向社会公示。
并列公开核对
-/
def check_fcd175a53953_9 : Rule := ⟨"市环境卫生主管部门根据经审定的餐厨垃圾收运、处置项目特许经营实施方案，", "通过招标等竞争方式选定特许经营者", .audience "向社会", "公示"⟩
theorem rule_fcd175a53953_9 (e : Evidence) :
    review check_fcd175a53953_9 e = .met ↔ fulfilled check_fcd175a53953_9 e :=
  met_iff check_fcd175a53953_9 e
example : tests check_fcd175a53953_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十八条（节选）　生态环境、市场监督管理、综合行政执法等部门应当接受政府服务热线平台的派单调度，及时办理和反馈处理情况，并接受督办核查。
并列行为核对
-/
def check_314e030b4cd6_18 : Rule := ⟨"生态环境、市场监督管理、综合行政执法等部门", "接受政府服务热线平台的派单调度，及时办理和反馈处理情况", .none, "接受督办核查"⟩
theorem rule_314e030b4cd6_18 (e : Evidence) :
    review check_314e030b4cd6_18 e = .met ↔ fulfilled check_314e030b4cd6_18 e :=
  met_iff check_314e030b4cd6_18 e
example : tests check_314e030b4cd6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院对常务委员会的决议、决定，应当认真贯彻执行，并在规定的时间内将贯彻执行的情况报告常务委员会。
并列行为核对
-/
def check_5c7e6830570b_28 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院对常务委员会的决议、决定，", "认真贯彻执行", .none, "在规定的时间内将贯彻执行的情况报告常务委员会"⟩
theorem rule_5c7e6830570b_28 (e : Evidence) :
    review check_5c7e6830570b_28 e = .met ↔ fulfilled check_5c7e6830570b_28 e :=
  met_iff check_5c7e6830570b_28 e
example : tests check_5c7e6830570b_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
