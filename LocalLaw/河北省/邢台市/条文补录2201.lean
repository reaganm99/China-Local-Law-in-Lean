import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第三条（节选）　市级传统村落申报、认定的具体办法由市人民政府制定。
制定编制主体
-/
def check_4c5890a747ac_3 : Rule := ⟨"市级传统村落申报、认定的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_4c5890a747ac_3 (e : Evidence) :
    review check_4c5890a747ac_3 e = .missing ↔ gap check_4c5890a747ac_3 e :=
  gap_iff check_4c5890a747ac_3 e
example : tests check_4c5890a747ac_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十八条（节选）　无害化处理场名单，由农业农村部门向社会公布。
公告发布主体
-/
def check_b4d157941a6c_28 : Rule := ⟨"无害化处理场名单，", "农业农村部门", .publish, "向社会公布", false, false⟩
theorem rule_b4d157941a6c_28 (e : Evidence) :
    review check_b4d157941a6c_28 e = .missing ↔ gap check_b4d157941a6c_28 e :=
  gap_iff check_b4d157941a6c_28 e
example : tests check_b4d157941a6c_28 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第五十条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_fa1053320658_50 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_fa1053320658_50 (e : Evidence) :
    review check_fa1053320658_50 e = .missing ↔ gap check_fa1053320658_50 e :=
  gap_iff check_fa1053320658_50 e
example : tests check_fa1053320658_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第五十三条（节选）　已批准的地方性法规解释，由常务委员会发布公告予以公布，
公告发布主体
-/
def check_fa1053320658_53 : Rule := ⟨"已批准的地方性法规解释，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_fa1053320658_53 (e : Evidence) :
    review check_fa1053320658_53 e = .missing ↔ gap check_fa1053320658_53 e :=
  gap_iff check_fa1053320658_53 e
example : tests check_fa1053320658_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第九条（节选）　城市市容和环境卫生责任区的责任人不明确的，由县级人民政府城市市容和环境卫生行政主管部门确定并予告知；
决定审批主体
-/
def check_b29cbe1416e3_9 : Rule := ⟨"城市市容和环境卫生责任区的责任人不明确的，", "县级人民政府城市市容和环境卫生行政主管部门", .decide, "确定并予告知", false, false⟩
theorem rule_b29cbe1416e3_9 (e : Evidence) :
    review check_b29cbe1416e3_9 e = .missing ↔ gap check_b29cbe1416e3_9 e :=
  gap_iff check_b29cbe1416e3_9 e
example : tests check_b29cbe1416e3_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十八条（节选）　城镇供水设施维护责任以结算水表为界，结算水表用水端以前的，由供水单位负责管理和维护；
办理管理主体
-/
def check_70730fdfe497_18 : Rule := ⟨"城镇供水设施维护责任以结算水表为界，结算水表用水端以前的，", "供水单位", .administer, "负责管理和维护", false, false⟩
theorem rule_70730fdfe497_18 (e : Evidence) :
    review check_70730fdfe497_18 e = .missing ↔ gap check_70730fdfe497_18 e :=
  gap_iff check_70730fdfe497_18 e
example : tests check_70730fdfe497_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十三条（节选）　中小学校、幼儿园开展家庭教育指导服务的形式、内容和课时等具体事项，由教育行政部门提出指导意见。
制定编制主体
-/
def check_bae0cf870a55_33 : Rule := ⟨"中小学校、幼儿园开展家庭教育指导服务的形式、内容和课时等具体事项，", "教育行政部门", .prepare, "提出指导意见", false, false⟩
theorem rule_bae0cf870a55_33 (e : Evidence) :
    review check_bae0cf870a55_33 e = .missing ↔ gap check_bae0cf870a55_33 e :=
  gap_iff check_bae0cf870a55_33 e
example : tests check_bae0cf870a55_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十六条（节选）　河道采砂权一般实行公开招标，由属地人民政府组织实施。
组织实施主体
-/
def check_f451e0e16617_16 : Rule := ⟨"河道采砂权一般实行公开招标，", "属地人民政府", .organize, "组织实施", false, false⟩
theorem rule_f451e0e16617_16 (e : Evidence) :
    review check_f451e0e16617_16 e = .missing ↔ gap check_f451e0e16617_16 e :=
  gap_iff check_f451e0e16617_16 e
example : tests check_f451e0e16617_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第十五条（节选）　地理界标、警示标识的管理维护，由历史名泉所在地的县级人民政府负责。
办理管理主体
-/
def check_256c269c871b_15 : Rule := ⟨"地理界标、警示标识的管理维护，", "历史名泉所在地的县级人民政府", .administer, "负责", false, false⟩
theorem rule_256c269c871b_15 (e : Evidence) :
    review check_256c269c871b_15 e = .missing ↔ gap check_256c269c871b_15 e :=
  gap_iff check_256c269c871b_15 e
example : tests check_256c269c871b_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
