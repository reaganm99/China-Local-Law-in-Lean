import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十三条（节选）　在旧城区改造时，已建成的中小学校、幼儿园生均用地面积低于本条例规定的，市、县（市、区）人民政府应当优先安排扩建用地。
条件履责分支核对
-/
def check_937947e8bcaf_13 : Rule := ⟨"在旧城区改造时，已建成的中小学校、幼儿园生均用地面积低于本条例规定的", .caseFact, "市、县（市、区）人民政府", .duty, "优先安排扩建用地"⟩
theorem rule_937947e8bcaf_13 (e : Evidence) :
    favorable (review check_937947e8bcaf_13 e) ↔ supported check_937947e8bcaf_13 e :=
  review_iff check_937947e8bcaf_13 e
example : tests check_937947e8bcaf_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十九条（节选）　社会主体捐建公办中小学校、幼儿园的，教育主管部门应当与捐建主体签订委托建设合同，明确中小学校、幼儿园的建设规模、建设内容、建设标准、装修要求、建设时序、竣工验收、无偿移交等事项。
条件履责分支核对
-/
def check_937947e8bcaf_19 : Rule := ⟨"社会主体捐建公办中小学校、幼儿园的", .caseFact, "教育主管部门", .duty, "与捐建主体签订委托建设合同，明确中小学校、幼儿园的建设规模、建设内容、建设标准、装修要求、建设时序、竣工验收、无偿移交等事项"⟩
theorem rule_937947e8bcaf_19 (e : Evidence) :
    favorable (review check_937947e8bcaf_19 e) ↔ supported check_937947e8bcaf_19 e :=
  review_iff check_937947e8bcaf_19 e
example : tests check_937947e8bcaf_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第九条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_d5f91d80b5c7_9 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_d5f91d80b5c7_9 (e : Evidence) :
    favorable (review check_d5f91d80b5c7_9 e) ↔ supported check_d5f91d80b5c7_9 e :=
  review_iff check_d5f91d80b5c7_9 e
example : tests check_d5f91d80b5c7_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十九条（节选）　供水、排水、供热、燃气、供电、通信、有线电视等专业运营单位，对物业服务区域内的相关管网、线路、检查井（包括井盖）等设备设施，经验收合格后，应当按照法律、法规规定和合同约定承担维修养护责任。
事后履责分支核对
-/
def check_704841aea4cf_49 : Rule := ⟨"供水、排水、供热、燃气、供电、通信、有线电视等专业运营单位，对物业服务区域内的相关管网、线路、检查井（包括井盖）等设备设施，经验收合格后", .after, "", .duty, "按照法律、法规规定和合同约定承担维修养护责任"⟩
theorem rule_704841aea4cf_49 (e : Evidence) :
    favorable (review check_704841aea4cf_49 e) ↔ supported check_704841aea4cf_49 e :=
  review_iff check_704841aea4cf_49 e
example : tests check_704841aea4cf_49 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第三十条（节选）　古树名木保护措施影响文物保护的，古树名木主管部门应当与文物主管部门协商，采取相应保护措施。
条件履责分支核对
-/
def check_b1187f136563_30 : Rule := ⟨"古树名木保护措施影响文物保护的", .caseFact, "古树名木主管部门", .duty, "与文物主管部门协商，采取相应保护措施"⟩
theorem rule_b1187f136563_30 (e : Evidence) :
    favorable (review check_b1187f136563_30 e) ↔ supported check_b1187f136563_30 e :=
  review_iff check_b1187f136563_30 e
example : tests check_b1187f136563_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第十二条（节选）　建设项目附属绿化工程绿化用地面积因客观环境限制达不到绿化用地标准但确需建设的，应当经行政审批主管部门会同规划主管部门和城市绿化主管部门审核，报本级人民政府批准。
条件履责分支核对
-/
def check_a7dab256e405_12 : Rule := ⟨"建设项目附属绿化工程绿化用地面积因客观环境限制达不到绿化用地标准但确需建设的", .caseFact, "", .duty, "经行政审批主管部门会同规划主管部门和城市绿化主管部门审核，报本级人民政府批准"⟩
theorem rule_a7dab256e405_12 (e : Evidence) :
    favorable (review check_a7dab256e405_12 e) ↔ supported check_a7dab256e405_12 e :=
  review_iff check_a7dab256e405_12 e
example : tests check_a7dab256e405_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十六条（节选）　工业固体废物产生单位委托他人利用工业固体废物的，应当对受托方的主体资格以及技术能力进行核实，依法签订书面合同，并在合同中明确利用方式以及污染防治要求等。
条件履责分支核对
-/
def check_f4bb120028fc_16 : Rule := ⟨"工业固体废物产生单位委托他人利用工业固体废物的", .caseFact, "", .duty, "对受托方的主体资格以及技术能力进行核实，依法签订书面合同，并在合同中明确利用方式以及污染防治要求等"⟩
theorem rule_f4bb120028fc_16 (e : Evidence) :
    favorable (review check_f4bb120028fc_16 e) ↔ supported check_f4bb120028fc_16 e :=
  review_iff check_f4bb120028fc_16 e
example : tests check_f4bb120028fc_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十六条（节选）　在用重型柴油车未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的，应当加装或者更换符合要求的污染控制装置。
条件履责分支核对
-/
def check_5b4100ec8d2b_16 : Rule := ⟨"在用重型柴油车未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的污染控制装置"⟩
theorem rule_5b4100ec8d2b_16 (e : Evidence) :
    favorable (review check_5b4100ec8d2b_16 e) ↔ supported check_5b4100ec8d2b_16 e :=
  review_iff check_5b4100ec8d2b_16 e
example : tests check_5b4100ec8d2b_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、旅游开发建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中编制水土保持专篇，提出水土流失预防和治理的对策、措施以及投资估算，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_c433522ff25f_10 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、旅游开发建设等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中编制水土保持专篇，提出水土流失预防和治理的对策、措施以及投资估算，并在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_c433522ff25f_10 (e : Evidence) :
    favorable (review check_c433522ff25f_10 e) ↔ supported check_c433522ff25f_10 e :=
  review_iff check_c433522ff25f_10 e
example : tests check_c433522ff25f_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第十三条（节选）　未建立住宅专项维修资金或者资金余额不足的，应当由所在地乡（镇）人民政府、街道办事处组织相关业主按照其专有部分占建筑物单元总面积的比例承担费用。
条件履责分支核对
-/
def check_b33ce7ed29b7_13 : Rule := ⟨"未建立住宅专项维修资金或者资金余额不足的", .caseFact, "", .duty, "由所在地乡（镇）人民政府、街道办事处组织相关业主按照其专有部分占建筑物单元总面积的比例承担费用"⟩
theorem rule_b33ce7ed29b7_13 (e : Evidence) :
    favorable (review check_b33ce7ed29b7_13 e) ↔ supported check_b33ce7ed29b7_13 e :=
  review_iff check_b33ce7ed29b7_13 e
example : tests check_b33ce7ed29b7_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
