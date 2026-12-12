import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第九条（节选）　任何单位和个人有权劝阻和举报危害水系安全、破坏水系附属设施和生态环境的行为。
主体权利行使
-/
def check_27ec65d568d8_9 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻和举报危害水系安全、破坏水系附属设施和生态环境的行为"⟩
theorem rule_27ec65d568d8_9 (x : Request) :
    basis check_27ec65d568d8_9 x = .entitled ↔ established check_27ec65d568d8_9 x :=
  basis_iff check_27ec65d568d8_9 x
example : tests check_27ec65d568d8_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第十九条（节选）　建设项目因安全、保密、环保、卫生、交通等原因需要与其他建设工程保持一定距离的，可以独立选址。
条件许可行为
-/
def check_751fefcb07a5_19 : Rule := ⟨.may, some "建设项目因安全、保密、环保、卫生、交通等原因需要与其他建设工程保持一定距离的", none, "独立选址"⟩
theorem rule_751fefcb07a5_19 (x : Request) :
    basis check_751fefcb07a5_19 x = .allowed ↔ established check_751fefcb07a5_19 x :=
  basis_iff check_751fefcb07a5_19 x
example : tests check_751fefcb07a5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_52e7d72d2274_20 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_52e7d72d2274_20 (x : Request) :
    basis check_52e7d72d2274_20 x = .allowed ↔ established check_52e7d72d2274_20 x :=
  basis_iff check_52e7d72d2274_20 x
example : tests check_52e7d72d2274_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第七条（节选）　既有住宅小区、公共建筑等增建、改建、扩建电动车停放充电场所及充电设施的，可以按照复合利用、功能兼容的原则合理安排；
条件许可行为
-/
def check_683f9d47e9aa_7 : Rule := ⟨.may, some "既有住宅小区、公共建筑等增建、改建、扩建电动车停放充电场所及充电设施的", none, "按照复合利用、功能兼容的原则合理安排"⟩
theorem rule_683f9d47e9aa_7 (x : Request) :
    basis check_683f9d47e9aa_7 x = .allowed ↔ established check_683f9d47e9aa_7 x :=
  basis_iff check_683f9d47e9aa_7 x
example : tests check_683f9d47e9aa_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十七条（节选）　对获得国家、省科技奖励的科技成果在本地实施转化的，可以依法将科技成果转化引导基金用于直接股权投资。
条件许可行为
-/
def check_feeca2d03bf8_17 : Rule := ⟨.may, some "对获得国家、省科技奖励的科技成果在本地实施转化的", none, "依法将科技成果转化引导基金用于直接股权投资"⟩
theorem rule_feeca2d03bf8_17 (x : Request) :
    basis check_feeca2d03bf8_17 x = .allowed ↔ established check_feeca2d03bf8_17 x :=
  basis_iff check_feeca2d03bf8_17 x
example : tests check_feeca2d03bf8_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十六条（节选）　热经营企业未严格履行特许经营协议或者供热服务保障能力不足的，集中供热行政主管部门可以报请本级人民政府依法变更或者终止特许经营协议。
条件许可行为
-/
def check_c1de39ad20a4_16 : Rule := ⟨.may, some "热经营企业未严格履行特许经营协议或者供热服务保障能力不足的", some "集中供热行政主管部门", "报请本级人民政府依法变更或者终止特许经营协议"⟩
theorem rule_c1de39ad20a4_16 (x : Request) :
    basis check_c1de39ad20a4_16 x = .allowed ↔ established check_c1de39ad20a4_16 x :=
  basis_iff check_c1de39ad20a4_16 x
example : tests check_c1de39ad20a4_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十二条（节选）　供热运行系统具备条件且符合环境保护相关标准和要求的，热经营企业可以适当提高热用户室内供热温度。
条件许可行为
-/
def check_c1de39ad20a4_22 : Rule := ⟨.may, some "供热运行系统具备条件且符合环境保护相关标准和要求的", some "热经营企业", "适当提高热用户室内供热温度"⟩
theorem rule_c1de39ad20a4_22 (x : Request) :
    basis check_c1de39ad20a4_22 x = .allowed ↔ established check_c1de39ad20a4_22 x :=
  basis_iff check_c1de39ad20a4_22 x
example : tests check_c1de39ad20a4_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第十九条（节选）　任何单位和个人有权向城市管理部门及其他有关部门投诉、举报餐厨垃圾产生、投放、收集、运输、处理活动中的违法行为。
主体权利行使
-/
def check_00fb21695229_19 : Rule := ⟨.right, none, some "任何单位和个人", "向城市管理部门及其他有关部门投诉、举报餐厨垃圾产生、投放、收集、运输、处理活动中的违法行为"⟩
theorem rule_00fb21695229_19 (x : Request) :
    basis check_00fb21695229_19 x = .entitled ↔ established check_00fb21695229_19 x :=
  basis_iff check_00fb21695229_19 x
example : tests check_00fb21695229_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
