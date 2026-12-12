import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十七条（节选）　单位和个人可以按照规定领养无主犬只。
主体许可行为
-/
def check_50f446337642_27 : Rule := ⟨.may, none, some "单位和个人", "按照规定领养无主犬只"⟩
theorem rule_50f446337642_27 (x : Request) :
    basis check_50f446337642_27 x = .allowed ↔ established check_50f446337642_27 x :=
  basis_iff check_50f446337642_27 x
example : tests check_50f446337642_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第十五条（节选）　责任不清的，所在地的县、区人民政府城市生活污水排放主管部门可以组织协调。
条件许可行为
-/
def check_0ab94f3eed60_15 : Rule := ⟨.may, some "责任不清的", some "所在地的县、区人民政府城市生活污水排放主管部门", "组织协调"⟩
theorem rule_0ab94f3eed60_15 (x : Request) :
    basis check_0ab94f3eed60_15 x = .allowed ↔ established check_0ab94f3eed60_15 x :=
  basis_iff check_0ab94f3eed60_15 x
example : tests check_0ab94f3eed60_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第八条（节选）　任何单位和个人有权对扬尘污染违法行为和不依法履行扬尘污染防治监管职责的行为进行举报。
主体权利行使
-/
def check_94eb813a40e6_8 : Rule := ⟨.right, none, some "任何单位和个人", "对扬尘污染违法行为和不依法履行扬尘污染防治监管职责的行为进行举报"⟩
theorem rule_94eb813a40e6_8 (x : Request) :
    basis check_94eb813a40e6_8 x = .entitled ↔ established check_94eb813a40e6_8 x :=
  basis_iff check_94eb813a40e6_8 x
example : tests check_94eb813a40e6_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三十条（节选）　有关单位可以组织文明督导员在车站、码头、道路、广场等公共场所开展文明行为监督、引导工作。
主体许可行为
-/
def check_96e99a09e514_30 : Rule := ⟨.may, none, some "有关单位", "组织文明督导员在车站、码头、道路、广场等公共场所开展文明行为监督、引导工作"⟩
theorem rule_96e99a09e514_30 (x : Request) :
    basis check_96e99a09e514_30 x = .allowed ↔ established check_96e99a09e514_30 x :=
  basis_iff check_96e99a09e514_30 x
example : tests check_96e99a09e514_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十条（节选）　有加装电梯意愿的业主可以申请所在乡镇人民政府、区政府派出机构、社区公共服务中心或者居民委员会予以协调、统一意见。
主体许可行为
-/
def check_39a349172ede_10 : Rule := ⟨.may, none, some "有加装电梯意愿的业主", "申请所在乡镇人民政府、区政府派出机构、社区公共服务中心或者居民委员会予以协调、统一意见"⟩
theorem rule_39a349172ede_10 (x : Request) :
    basis check_39a349172ede_10 x = .allowed ↔ established check_39a349172ede_10 x :=
  basis_iff check_39a349172ede_10 x
example : tests check_39a349172ede_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十二条（节选）　申请人可以推选业主代表或者书面委托第三方代理加装电梯相关事项。
主体许可行为
-/
def check_39a349172ede_12 : Rule := ⟨.may, none, some "申请人", "推选业主代表或者书面委托第三方代理加装电梯相关事项"⟩
theorem rule_39a349172ede_12 (x : Request) :
    basis check_39a349172ede_12 x = .allowed ↔ established check_39a349172ede_12 x :=
  basis_iff check_39a349172ede_12 x
example : tests check_39a349172ede_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十五条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_d9ed3b481b33_15 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_d9ed3b481b33_15 (x : Request) :
    basis check_d9ed3b481b33_15 x = .allowed ↔ established check_d9ed3b481b33_15 x :=
  basis_iff check_d9ed3b481b33_15 x
example : tests check_d9ed3b481b33_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十七条（节选）　生态环境主管部门可以采用电子标签、电子围栏、排放监控等技术手段对非道路移动机械进行监督管理。
主体许可行为
-/
def check_d9ed3b481b33_17 : Rule := ⟨.may, none, some "生态环境主管部门", "采用电子标签、电子围栏、排放监控等技术手段对非道路移动机械进行监督管理"⟩
theorem rule_d9ed3b481b33_17 (x : Request) :
    basis check_d9ed3b481b33_17 x = .allowed ↔ established check_d9ed3b481b33_17 x :=
  basis_iff check_d9ed3b481b33_17 x
example : tests check_d9ed3b481b33_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
