import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第七条（节选）　开发建设单位在办理建设工程施工许可证前，应当向供热行政主管部门提交供热设施建设方案，
报告报送要求
-/
def check_d01c37a854c2_7 : Rule := ⟨"开发建设单位在办理建设工程施工许可证前，", none, "向供热行政主管部门", none, .report, "提交", "供热设施建设方案"⟩
theorem rule_d01c37a854c2_7 (e : Evidence) :
    review check_d01c37a854c2_7 e = .missing ↔ gap check_d01c37a854c2_7 e :=
  gap_iff check_d01c37a854c2_7 e
example : tests check_d01c37a854c2_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第十九条（节选）　合同应当载明商品房的建筑面积、使用面积、价格、交付日期、质量要求、前期物业服务项目、物业管理方式及双方的违约责任。
登记备案要求
-/
def check_20d1ccc376ad_19 : Rule := ⟨"合同", none, "", none, .register, "载明", "商品房的建筑面积、使用面积、价格、交付日期、质量要求、前期物业服务项目、物业管理方式及双方的违约责任"⟩
theorem rule_20d1ccc376ad_19 (e : Evidence) :
    review check_20d1ccc376ad_19 e = .missing ↔ gap check_20d1ccc376ad_19 e :=
  gap_iff check_20d1ccc376ad_19 e
example : tests check_20d1ccc376ad_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第八条（节选）　企业信用信息应当向社会公示，
公示公开要求
-/
def check_41179af19f2f_8 : Rule := ⟨"企业信用信息", none, "向社会", none, .publish, "公示", ""⟩
theorem rule_41179af19f2f_8 (e : Evidence) :
    review check_41179af19f2f_8 e = .missing ↔ gap check_41179af19f2f_8 e :=
  gap_iff check_41179af19f2f_8 e
example : tests check_41179af19f2f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第四十二条（节选）　对享受政府扶持政策的经营性市场，应当将市场摊位和商铺情况向社会公示，
公示公开要求
-/
def check_95bc22e31300_42 : Rule := ⟨"对享受政府扶持政策的经营性市场，", none, "将市场摊位和商铺情况", some "向社会", .publish, "公示", ""⟩
theorem rule_95bc22e31300_42 (e : Evidence) :
    review check_95bc22e31300_42 e = .missing ↔ gap check_95bc22e31300_42 e :=
  gap_iff check_95bc22e31300_42 e
example : tests check_95bc22e31300_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十一条（节选）　依法划定的水生态保护区应当向社会公布。
公示公开要求
-/
def check_cc71a3922a2c_31 : Rule := ⟨"依法划定的水生态保护区", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_cc71a3922a2c_31 (e : Evidence) :
    review check_cc71a3922a2c_31 e = .missing ↔ gap check_cc71a3922a2c_31 e :=
  gap_iff check_cc71a3922a2c_31 e
example : tests check_cc71a3922a2c_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十条（节选）　列入停产或淘汰的历史设备在拆除或处置前，应当告知本溪湖工业遗产群保护管理机构，
通知告知要求
-/
def check_316188302870_20 : Rule := ⟨"列入停产或淘汰的历史设备在拆除或处置前，", none, "", none, .notify, "告知", "本溪湖工业遗产群保护管理机构"⟩
theorem rule_316188302870_20 (e : Evidence) :
    review check_316188302870_20 e = .missing ↔ gap check_316188302870_20 e :=
  gap_iff check_316188302870_20 e
example : tests check_316188302870_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
