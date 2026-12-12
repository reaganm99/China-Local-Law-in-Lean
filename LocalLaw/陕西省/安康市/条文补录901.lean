import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第二十一条（节选）　中小学校可以按照规定统筹安排公用经费等资金开展劳动教育。
主体许可行为
-/
def check_5861900f2674_21 : Rule := ⟨.may, none, some "中小学校", "按照规定统筹安排公用经费等资金开展劳动教育"⟩
theorem rule_5861900f2674_21 (x : Request) :
    basis check_5861900f2674_21 x = .allowed ↔ established check_5861900f2674_21 x :=
  basis_iff check_5861900f2674_21 x
example : tests check_5861900f2674_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第六条（节选）　检举、控告经查证属实的，化龙山保护区管理机构可以给予检举人、控告人适当奖励。
条件许可行为
-/
def check_bc198767c740_6 : Rule := ⟨.may, some "检举、控告经查证属实的", some "化龙山保护区管理机构", "给予检举人、控告人适当奖励"⟩
theorem rule_bc198767c740_6 (x : Request) :
    basis check_bc198767c740_6 x = .allowed ↔ established check_bc198767c740_6 x :=
  basis_iff check_bc198767c740_6 x
example : tests check_bc198767c740_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十一条（节选）　化龙山保护区管理机构可以与高校、科研机构在资源调查、森林生态系统监测、迁徙物种保护、外来物种入侵、发掘可持续利用生物资源、科技成果转化等领域开展合作研究。
主体许可行为
-/
def check_bc198767c740_21 : Rule := ⟨.may, none, some "化龙山保护区管理机构", "与高校、科研机构在资源调查、森林生态系统监测、迁徙物种保护、外来物种入侵、发掘可持续利用生物资源、科技成果转化等领域开展合作研究"⟩
theorem rule_bc198767c740_21 (x : Request) :
    basis check_bc198767c740_21 x = .allowed ↔ established check_bc198767c740_21 x :=
  basis_iff check_bc198767c740_21 x
example : tests check_bc198767c740_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三十五条（节选）　化龙山保护区区域内的单位、个人以及进入化龙山保护区的人员不服从化龙山保护区管理机构管理的，化龙山保护区管理机构有权予以劝阻、制止；
条件权利行使
-/
def check_bc198767c740_35 : Rule := ⟨.right, some "化龙山保护区区域内的单位、个人以及进入化龙山保护区的人员不服从化龙山保护区管理机构管理的", some "化龙山保护区管理机构", "予以劝阻、制止"⟩
theorem rule_bc198767c740_35 (x : Request) :
    basis check_bc198767c740_35 x = .entitled ↔ established check_bc198767c740_35 x :=
  basis_iff check_bc198767c740_35 x
example : tests check_bc198767c740_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十一条（节选）　居家养老服务机构购买机构综合责任保险的，市、县（市、区）人民政府可以给予补贴。
条件许可行为
-/
def check_7b9186209e1a_31 : Rule := ⟨.may, some "居家养老服务机构购买机构综合责任保险的", some "市、县（市、区）人民政府", "给予补贴"⟩
theorem rule_7b9186209e1a_31 (x : Request) :
    basis check_7b9186209e1a_31 x = .allowed ↔ established check_7b9186209e1a_31 x :=
  basis_iff check_7b9186209e1a_31 x
example : tests check_7b9186209e1a_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十八条（节选）　建筑物业主有土地使用权的，建筑物业主可以在城市管理部门指导下设置临时公共停车位。
条件许可行为
-/
def check_70263bde4585_18 : Rule := ⟨.may, some "建筑物业主有土地使用权的", some "建筑物业主", "在城市管理部门指导下设置临时公共停车位"⟩
theorem rule_70263bde4585_18 (x : Request) :
    basis check_70263bde4585_18 x = .allowed ↔ established check_70263bde4585_18 x :=
  basis_iff check_70263bde4585_18 x
example : tests check_70263bde4585_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第三十八条（节选）　无正当理由拒不缴纳或者逃避缴纳停车费的，停车场经营、管理者可以依法追缴。
条件许可行为
-/
def check_70263bde4585_38 : Rule := ⟨.may, some "无正当理由拒不缴纳或者逃避缴纳停车费的", some "停车场经营、管理者", "依法追缴"⟩
theorem rule_70263bde4585_38 (x : Request) :
    basis check_70263bde4585_38 x = .allowed ↔ established check_70263bde4585_38 x :=
  basis_iff check_70263bde4585_38 x
example : tests check_70263bde4585_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第九条（节选）　任何单位和个人有权对污染和损害汉江流域水质的行为进行举报。
主体权利行使
-/
def check_cd8b0bce80e4_9 : Rule := ⟨.right, none, some "任何单位和个人", "对污染和损害汉江流域水质的行为进行举报"⟩
theorem rule_cd8b0bce80e4_9 (x : Request) :
    basis check_cd8b0bce80e4_9 x = .entitled ↔ established check_cd8b0bce80e4_9 x :=
  basis_iff check_cd8b0bce80e4_9 x
example : tests check_cd8b0bce80e4_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第十四条（节选）　市、县（市、区）水行政主管部门可以按照有关规定选聘护（巡）河员。
主体许可行为
-/
def check_37668a2b39dc_14 : Rule := ⟨.may, none, some "市、县（市、区）水行政主管部门", "按照有关规定选聘护（巡）河员"⟩
theorem rule_37668a2b39dc_14 (x : Request) :
    basis check_37668a2b39dc_14 x = .allowed ↔ established check_37668a2b39dc_14 x :=
  basis_iff check_37668a2b39dc_14 x
example : tests check_37668a2b39dc_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第二十四条（节选）　业主可以设立业主大会。
主体许可行为
-/
def check_653562bb8a03_24 : Rule := ⟨.may, none, some "业主", "设立业主大会"⟩
theorem rule_653562bb8a03_24 (x : Request) :
    basis check_653562bb8a03_24 x = .allowed ↔ established check_653562bb8a03_24 x :=
  basis_iff check_653562bb8a03_24 x
example : tests check_653562bb8a03_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十二条（节选）　市人民政府可以根据本行政区域实际情况组织开展土壤污染状况详查。
主体许可行为
-/
def check_5d7e0c0b3893_22 : Rule := ⟨.may, none, some "市人民政府", "根据本行政区域实际情况组织开展土壤污染状况详查"⟩
theorem rule_5d7e0c0b3893_22 (x : Request) :
    basis check_5d7e0c0b3893_22 x = .allowed ↔ established check_5d7e0c0b3893_22 x :=
  basis_iff check_5d7e0c0b3893_22 x
example : tests check_5d7e0c0b3893_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十一条（节选）　市、县（市、区）人民政府可以在硒资源集中分布区域内设立硒资源保护地。
主体许可行为
-/
def check_cb192b0190a6_11 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "在硒资源集中分布区域内设立硒资源保护地"⟩
theorem rule_cb192b0190a6_11 (x : Request) :
    basis check_cb192b0190a6_11 x = .allowed ↔ established check_cb192b0190a6_11 x :=
  basis_iff check_cb192b0190a6_11 x
example : tests check_cb192b0190a6_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十二条（节选）　市、县（市、区）相关协会或者组织可以依法建立统一的硒产品区域公共品牌。
主体许可行为
-/
def check_cb192b0190a6_22 : Rule := ⟨.may, none, some "市、县（市、区）相关协会或者组织", "依法建立统一的硒产品区域公共品牌"⟩
theorem rule_cb192b0190a6_22 (x : Request) :
    basis check_cb192b0190a6_22 x = .allowed ↔ established check_cb192b0190a6_22 x :=
  basis_iff check_cb192b0190a6_22 x
example : tests check_cb192b0190a6_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
