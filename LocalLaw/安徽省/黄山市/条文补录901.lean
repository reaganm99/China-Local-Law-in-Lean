import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十八条（节选）　维修资金确有困难的，可以向徽州古城保护管理机构申请适当补助。
条件许可行为
-/
def check_e00c3f7fa86a_18 : Rule := ⟨.may, some "维修资金确有困难的", none, "向徽州古城保护管理机构申请适当补助"⟩
theorem rule_e00c3f7fa86a_18 (x : Request) :
    basis check_e00c3f7fa86a_18 x = .allowed ↔ established check_e00c3f7fa86a_18 x :=
  basis_iff check_e00c3f7fa86a_18 x
example : tests check_e00c3f7fa86a_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第三条（节选）　市人民代表大会及其常务委员会可以对本行政区域内城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规。
主体许可行为
-/
def check_22728c35aecf_3 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对本行政区域内城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规"⟩
theorem rule_22728c35aecf_3 (x : Request) :
    basis check_22728c35aecf_3 x = .allowed ↔ established check_22728c35aecf_3 x :=
  basis_iff check_22728c35aecf_3 x
example : tests check_22728c35aecf_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第六条（节选）　任何单位和个人有权劝阻或者通过12345、110、互联网在线养犬管理平台等渠道举报违法养犬行为。
主体权利行使
-/
def check_1697c28ebab5_6 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻或者通过12345、110、互联网在线养犬管理平台等渠道举报违法养犬行为"⟩
theorem rule_1697c28ebab5_6 (x : Request) :
    basis check_1697c28ebab5_6 x = .entitled ↔ established check_1697c28ebab5_6 x :=
  basis_iff check_1697c28ebab5_6 x
example : tests check_1697c28ebab5_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第二十六条（节选）　拒不停止违法行为的，可以没收钓具。
条件许可行为
-/
def check_11481a4da9fc_26 : Rule := ⟨.may, some "拒不停止违法行为的", none, "没收钓具"⟩
theorem rule_11481a4da9fc_26 (x : Request) :
    basis check_11481a4da9fc_26 x = .allowed ↔ established check_11481a4da9fc_26 x :=
  basis_iff check_11481a4da9fc_26 x
example : tests check_11481a4da9fc_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十四条（节选）　捐赠古建筑散落构件给文物收藏单位的，可以给予适当补偿。
条件许可行为
-/
def check_3fbcb742542d_14 : Rule := ⟨.may, some "捐赠古建筑散落构件给文物收藏单位的", none, "给予适当补偿"⟩
theorem rule_3fbcb742542d_14 (x : Request) :
    basis check_3fbcb742542d_14 x = .allowed ↔ established check_3fbcb742542d_14 x :=
  basis_iff check_3fbcb742542d_14 x
example : tests check_3fbcb742542d_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十二条（节选）　市、县（区）人民政府可以对农户和村集体经济组织的乡村民宿产业贷款提供贴息补助。
主体许可行为
-/
def check_2b9aee0fd7bf_12 : Rule := ⟨.may, none, some "市、县（区）人民政府", "对农户和村集体经济组织的乡村民宿产业贷款提供贴息补助"⟩
theorem rule_2b9aee0fd7bf_12 (x : Request) :
    basis check_2b9aee0fd7bf_12 x = .allowed ↔ established check_2b9aee0fd7bf_12 x :=
  basis_iff check_2b9aee0fd7bf_12 x
example : tests check_2b9aee0fd7bf_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十五条（节选）　市、县（区）人民政府可以将民宿纳入文化和旅游消费惠民、会展节庆活动内容范围。
主体许可行为
-/
def check_2b9aee0fd7bf_15 : Rule := ⟨.may, none, some "市、县（区）人民政府", "将民宿纳入文化和旅游消费惠民、会展节庆活动内容范围"⟩
theorem rule_2b9aee0fd7bf_15 (x : Request) :
    basis check_2b9aee0fd7bf_15 x = .allowed ↔ established check_2b9aee0fd7bf_15 x :=
  basis_iff check_2b9aee0fd7bf_15 x
example : tests check_2b9aee0fd7bf_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
