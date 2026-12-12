import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十八条（节选）　学校可以根据维持设施运营的需要向使用体育场地设施的公众收取必要的费用。
主体许可行为
-/
def check_3d0e9796345c_18 : Rule := ⟨.may, none, some "学校", "根据维持设施运营的需要向使用体育场地设施的公众收取必要的费用"⟩
theorem rule_3d0e9796345c_18 (x : Request) :
    basis check_3d0e9796345c_18 x = .allowed ↔ established check_3d0e9796345c_18 x :=
  basis_iff check_3d0e9796345c_18 x
example : tests check_3d0e9796345c_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第二十九条（节选）　床位有剩余的，可以向社会开放。
条件许可行为
-/
def check_63739f6a5d7f_29 : Rule := ⟨.may, some "床位有剩余的", none, "向社会开放"⟩
theorem rule_63739f6a5d7f_29 (x : Request) :
    basis check_63739f6a5d7f_29 x = .allowed ↔ established check_63739f6a5d7f_29 x :=
  basis_iff check_63739f6a5d7f_29 x
example : tests check_63739f6a5d7f_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第八条（节选）　任何单位和个人有权对农村自建房建设和使用活动中的违法行为进行举报。
主体权利行使
-/
def check_f22978287496_8 : Rule := ⟨.right, none, some "任何单位和个人", "对农村自建房建设和使用活动中的违法行为进行举报"⟩
theorem rule_f22978287496_8 (x : Request) :
    basis check_f22978287496_8 x = .entitled ↔ established check_f22978287496_8 x :=
  basis_iff check_f22978287496_8 x
example : tests check_f22978287496_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二十七条（节选）　农村村民可以通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅,依法依规从事经营活动。
主体许可行为
-/
def check_f22978287496_27 : Rule := ⟨.may, none, some "农村村民", "通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅,依法依规从事经营活动"⟩
theorem rule_f22978287496_27 (x : Request) :
    basis check_f22978287496_27 x = .allowed ↔ established check_f22978287496_27 x :=
  basis_iff check_f22978287496_27 x
example : tests check_f22978287496_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十三条（节选）　市、县(市、区)人民政府住房和城乡建设、规划和自然资源等主管部门可以组织相关社会团体开展下乡服务,引导建筑师、规划师等专家和技术骨干参与农村自建房设计和建设的实施指导,提升农村自建房的安全性和建筑品质。
主体许可行为
-/
def check_f22978287496_33 : Rule := ⟨.may, none, some "市、县(市、区)人民政府住房和城乡建设、规划和自然资源等主管部门", "组织相关社会团体开展下乡服务,引导建筑师、规划师等专家和技术骨干参与农村自建房设计和建设的实施指导,提升农村自建房的安全性和建筑品质"⟩
theorem rule_f22978287496_33 (x : Request) :
    basis check_f22978287496_33 x = .allowed ↔ established check_f22978287496_33 x :=
  basis_iff check_f22978287496_33 x
example : tests check_f22978287496_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十一条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_a4984693d1e8_31 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_a4984693d1e8_31 (x : Request) :
    basis check_a4984693d1e8_31 x = .allowed ↔ established check_a4984693d1e8_31 x :=
  basis_iff check_a4984693d1e8_31 x
example : tests check_a4984693d1e8_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十九条（节选）　主任会议认为该法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_a4984693d1e8_39 : Rule := ⟨.may, some "主任会议认为该法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_a4984693d1e8_39 (x : Request) :
    basis check_a4984693d1e8_39 x = .allowed ↔ established check_a4984693d1e8_39 x :=
  basis_iff check_a4984693d1e8_39 x
example : tests check_a4984693d1e8_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十四条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以适时组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_a4984693d1e8_64 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "适时组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_a4984693d1e8_64 (x : Request) :
    basis check_a4984693d1e8_64 x = .allowed ↔ established check_a4984693d1e8_64 x :=
  basis_iff check_a4984693d1e8_64 x
example : tests check_a4984693d1e8_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第二十五条（节选）　因抢险、处置突发事故等紧急情况需要砍伐城市树木的，可以先行处理并及时报告城市绿化主管部门和绿地管理单位。
条件许可行为
-/
def check_2d6f0502d85c_25 : Rule := ⟨.may, some "因抢险、处置突发事故等紧急情况需要砍伐城市树木的", none, "先行处理并及时报告城市绿化主管部门和绿地管理单位"⟩
theorem rule_2d6f0502d85c_25 (x : Request) :
    basis check_2d6f0502d85c_25 x = .allowed ↔ established check_2d6f0502d85c_25 x :=
  basis_iff check_2d6f0502d85c_25 x
example : tests check_2d6f0502d85c_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第九条（节选）　市、县（市、区）人民政府可以采取县招乡用、乡招村用等方式鼓励和支持具有执业（助理）医师资格的人员到公立基层医疗卫生机构工作。
主体许可行为
-/
def check_e566fd6e885a_9 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "采取县招乡用、乡招村用等方式鼓励和支持具有执业（助理）医师资格的人员到公立基层医疗卫生机构工作"⟩
theorem rule_e566fd6e885a_9 (x : Request) :
    basis check_e566fd6e885a_9 x = .allowed ↔ established check_e566fd6e885a_9 x :=
  basis_iff check_e566fd6e885a_9 x
example : tests check_e566fd6e885a_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十九条（节选）　市环境保护主管部门可以依法委托其所属的市机动车排气污染管理机构会同有关部门对机动车和非道路移动机械排气污染防治进行监督管理。
主体许可行为
-/
def check_4a6dbf91c731_19 : Rule := ⟨.may, none, some "市环境保护主管部门", "依法委托其所属的市机动车排气污染管理机构会同有关部门对机动车和非道路移动机械排气污染防治进行监督管理"⟩
theorem rule_4a6dbf91c731_19 (x : Request) :
    basis check_4a6dbf91c731_19 x = .allowed ↔ established check_4a6dbf91c731_19 x :=
  basis_iff check_4a6dbf91c731_19 x
example : tests check_4a6dbf91c731_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第二十七条（节选）　公民有权劝阻、制止、举报不文明行为。
主体权利行使
-/
def check_e810d1c5a589_27 : Rule := ⟨.right, none, some "公民", "劝阻、制止、举报不文明行为"⟩
theorem rule_e810d1c5a589_27 (x : Request) :
    basis check_e810d1c5a589_27 x = .entitled ↔ established check_e810d1c5a589_27 x :=
  basis_iff check_e810d1c5a589_27 x
example : tests check_e810d1c5a589_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第二十二条（节选）　停车供需矛盾突出的重点区域周边道路具备节假日、夜间等时段性停车条件的，公安机关交通管理部门可以设置限时段道路临时停车泊位。
条件许可行为
-/
def check_75f9b2eea2da_22 : Rule := ⟨.may, some "停车供需矛盾突出的重点区域周边道路具备节假日、夜间等时段性停车条件的", some "公安机关交通管理部门", "设置限时段道路临时停车泊位"⟩
theorem rule_75f9b2eea2da_22 (x : Request) :
    basis check_75f9b2eea2da_22 x = .allowed ↔ established check_75f9b2eea2da_22 x :=
  basis_iff check_75f9b2eea2da_22 x
example : tests check_75f9b2eea2da_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第七条（节选）　任何单位和个人有权对村庄规划建设活动中的违法、违纪行为进行举报。
主体权利行使
-/
def check_f1fafba5e8d3_7 : Rule := ⟨.right, none, some "任何单位和个人", "对村庄规划建设活动中的违法、违纪行为进行举报"⟩
theorem rule_f1fafba5e8d3_7 (x : Request) :
    basis check_f1fafba5e8d3_7 x = .entitled ↔ established check_f1fafba5e8d3_7 x :=
  basis_iff check_f1fafba5e8d3_7 x
example : tests check_f1fafba5e8d3_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
