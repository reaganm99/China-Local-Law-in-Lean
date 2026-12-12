import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十五条（节选）　市、区县人民政府有关部门应当按照职责准确、及时、完整地向政务服务平台汇集政务信息。
明示办理依据核对
-/
def check_3f81740941e3_25 : Rule :=
  ⟨"市、区县人民政府有关部门应当", false, "按照职责", "准确、及时、完整地向政务服务平台汇集政务信息", .division, false⟩
theorem rule_3f81740941e3_25 (e : Evidence) :
    review check_3f81740941e3_25 e = .met ↔ observed check_3f81740941e3_25 e :=
  met_iff check_3f81740941e3_25 e
example : tests check_3f81740941e3_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十八条（节选）　老年人需要获得律师帮助，但无力支付律师费用的，司法行政部门应当依照有关规定为老年人提供法律援助。
明示办理依据核对
-/
def check_a7c6648bb08a_28 : Rule :=
  ⟨"老年人需要获得律师帮助，但无力支付律师费用的，司法行政部门应当", false, "依照有关规定", "为老年人提供法律援助", .rules, false⟩
theorem rule_a7c6648bb08a_28 (e : Evidence) :
    review check_a7c6648bb08a_28 e = .met ↔ observed check_a7c6648bb08a_28 e :=
  met_iff check_a7c6648bb08a_28 e
example : tests check_a7c6648bb08a_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十一条（节选）　根据相关主体申请或者项目推进需要，街道办事处、镇人民政府和居民委员会、村民委员会应当按照职责，通过矛盾纠纷化解平台等渠道听取意见建议，
明示办理依据核对
-/
def check_ee104240cedd_41 : Rule :=
  ⟨"根据相关主体申请或者项目推进需要，街道办事处、镇人民政府和居民委员会、村民委员会应当", false, "按照职责", "通过矛盾纠纷化解平台等渠道听取意见建议", .division, false⟩
theorem rule_ee104240cedd_41 (e : Evidence) :
    review check_ee104240cedd_41 e = .met ↔ observed check_ee104240cedd_41 e :=
  met_iff check_ee104240cedd_41 e
example : tests check_ee104240cedd_41 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七条（节选）　鼓励、吸引社会资本投资市政设施建设，并可以按照有关规定运营市政设施。
可选办理依据核对
-/
def check_1d68ba7b3e30_7 : Rule :=
  ⟨"鼓励、吸引社会资本投资市政设施建设，并可以", true, "按照有关规定", "运营市政设施", .rules, false⟩
theorem rule_1d68ba7b3e30_7 (e : Evidence) :
    review check_1d68ba7b3e30_7 e = .met ↔ observed check_1d68ba7b3e30_7 e :=
  met_iff check_1d68ba7b3e30_7 e
example : tests check_1d68ba7b3e30_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二十五条（节选）　逾期不补报的，应当按规定向水行政主管部门缴纳水土流失防治费，
明示办理依据核对
-/
def check_6dd2040e348e_25 : Rule :=
  ⟨"逾期不补报的，应当", false, "按规定", "向水行政主管部门缴纳水土流失防治费", .rules, false⟩
theorem rule_6dd2040e348e_25 (e : Evidence) :
    review check_6dd2040e348e_25 e = .met ↔ observed check_6dd2040e348e_25 e :=
  met_iff check_6dd2040e348e_25 e
example : tests check_6dd2040e348e_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十八条（节选）　行政机关裁决民事商事纠纷或者行政争议应当按照规定进行调解，
明示办理依据核对
-/
def check_dab875d950e5_28 : Rule :=
  ⟨"行政机关裁决民事商事纠纷或者行政争议应当", false, "按照规定", "进行调解", .rules, false⟩
theorem rule_dab875d950e5_28 (e : Evidence) :
    review check_dab875d950e5_28 e = .met ↔ observed check_dab875d950e5_28 e :=
  met_iff check_dab875d950e5_28 e
example : tests check_dab875d950e5_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
