import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第二十条（节选）　市人民代表大会常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_11d725c005da_20 : Rule := ⟨.right, none, some "市人民代表大会常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_11d725c005da_20 (x : Request) :
    basis check_11d725c005da_20 x = .entitled ↔ established check_11d725c005da_20 x :=
  basis_iff check_11d725c005da_20 x
example : tests check_11d725c005da_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第四十八条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_11d725c005da_48 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_11d725c005da_48 (x : Request) :
    basis check_11d725c005da_48 x = .allowed ↔ established check_11d725c005da_48 x :=
  basis_iff check_11d725c005da_48 x
example : tests check_11d725c005da_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十八条（节选）　常务委员会会议审议地方性法规案时，列席人员可以提出意见和建议。
条件许可行为
-/
def check_11d725c005da_58 : Rule := ⟨.may, some "常务委员会会议审议地方性法规案时", some "列席人员", "提出意见和建议"⟩
theorem rule_11d725c005da_58 (x : Request) :
    basis check_11d725c005da_58 x = .allowed ↔ established check_11d725c005da_58 x :=
  basis_iff check_11d725c005da_58 x
example : tests check_11d725c005da_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十五条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构可以组织对市人民代表大会及其常务委员会制定的有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_11d725c005da_95 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "组织对市人民代表大会及其常务委员会制定的有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_11d725c005da_95 (x : Request) :
    basis check_11d725c005da_95 x = .allowed ↔ established check_11d725c005da_95 x :=
  basis_iff check_11d725c005da_95 x
example : tests check_11d725c005da_95 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十九条（节选）　任何单位和个人有权对不文明行为进行劝阻和投诉举报。
主体权利行使
-/
def check_7db97db6278d_39 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为进行劝阻和投诉举报"⟩
theorem rule_7db97db6278d_39 (x : Request) :
    basis check_7db97db6278d_39 x = .entitled ↔ established check_7db97db6278d_39 x :=
  basis_iff check_7db97db6278d_39 x
example : tests check_7db97db6278d_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十五条（节选）　住宅小区周边城市道路具备夜间、法定节假日等时段性停车条件的，公安机关交通管理部门可以[施划]{.smallcaps}设置免费的时段性路内停车泊位。
条件许可行为
-/
def check_ca3aba27e2bb_25 : Rule := ⟨.may, some "住宅小区周边城市道路具备夜间、法定节假日等时段性停车条件的", some "公安机关交通管理部门", "[施划]{.smallcaps}设置免费的时段性路内停车泊位"⟩
theorem rule_ca3aba27e2bb_25 (x : Request) :
    basis check_ca3aba27e2bb_25 x = .allowed ↔ established check_ca3aba27e2bb_25 x :=
  basis_iff check_ca3aba27e2bb_25 x
example : tests check_ca3aba27e2bb_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第十条（节选）　有条件的县（区）人民政府可以提高补助标准。
主体许可行为
-/
def check_4df25df5a7c3_10 : Rule := ⟨.may, none, some "有条件的县（区）人民政府", "提高补助标准"⟩
theorem rule_4df25df5a7c3_10 (x : Request) :
    basis check_4df25df5a7c3_10 x = .allowed ↔ established check_4df25df5a7c3_10 x :=
  basis_iff check_4df25df5a7c3_10 x
example : tests check_4df25df5a7c3_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十四条（节选）　重度残疾人、视力残疾人等需要陪护的，可以有一名陪护人员免费陪同进入。
条件许可行为
-/
def check_4df25df5a7c3_24 : Rule := ⟨.may, some "重度残疾人、视力残疾人等需要陪护的", none, "有一名陪护人员免费陪同进入"⟩
theorem rule_4df25df5a7c3_24 (x : Request) :
    basis check_4df25df5a7c3_24 x = .allowed ↔ established check_4df25df5a7c3_24 x :=
  basis_iff check_4df25df5a7c3_24 x
example : tests check_4df25df5a7c3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第十一条（节选）　老旧居住小区没有配置物业服务用房的，县（区）人民政府可以依法将闲置的公有房屋或者场地提供给物业服务人、业主委员会或者物业管理委员会使用。
条件许可行为
-/
def check_cbae8a51b995_11 : Rule := ⟨.may, some "老旧居住小区没有配置物业服务用房的", some "县（区）人民政府", "依法将闲置的公有房屋或者场地提供给物业服务人、业主委员会或者物业管理委员会使用"⟩
theorem rule_cbae8a51b995_11 (x : Request) :
    basis check_cbae8a51b995_11 x = .allowed ↔ established check_cbae8a51b995_11 x :=
  basis_iff check_cbae8a51b995_11 x
example : tests check_cbae8a51b995_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第三十六条（节选）　业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_cbae8a51b995_36 : Rule := ⟨.may, some "业主大会、业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_cbae8a51b995_36 (x : Request) :
    basis check_cbae8a51b995_36 x = .allowed ↔ established check_cbae8a51b995_36 x :=
  basis_iff check_cbae8a51b995_36 x
example : tests check_cbae8a51b995_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
