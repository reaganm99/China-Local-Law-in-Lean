import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十二条（节选）　村民委员会（居民委员会）应当根据专项保护规划将保护要求纳入村规民约，
行动与明示依据核对
-/
def check_35a9ae37604f_22 : Rule := ⟨"村民委员会（居民委员会）", .reference, "根据专项保护规划将保护要求", "纳入村规民约"⟩
theorem rule_35a9ae37604f_22 (e : Evidence) :
    review check_35a9ae37604f_22 e = .met ↔ fulfilled check_35a9ae37604f_22 e :=
  met_iff check_35a9ae37604f_22 e
example : tests check_35a9ae37604f_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十一条（节选）　编制立法规划、制定立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_578ea3df8164_11 : Rule := ⟨"编制立法规划、制定立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_578ea3df8164_11 (e : Evidence) :
    review check_578ea3df8164_11 e = .met ↔ fulfilled check_578ea3df8164_11 e :=
  met_iff check_578ea3df8164_11 e
example : tests check_578ea3df8164_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十五条（节选）　热源单位与供热单位、供热单位与热用户应当依法签订供热用热服务合同。
行动合法性核对
-/
def check_f0c5a083d1f8_15 : Rule := ⟨"热源单位与供热单位、供热单位与热用户", .lawful, "依法", "签订供热用热服务合同"⟩
theorem rule_f0c5a083d1f8_15 (e : Evidence) :
    review check_f0c5a083d1f8_15 e = .met ↔ fulfilled check_f0c5a083d1f8_15 e :=
  met_iff check_f0c5a083d1f8_15 e
example : tests check_f0c5a083d1f8_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第二十四条（节选）　市、县级人民政府及有关部门应当依法完善城市公共汽车客运的成品油价格补贴、新能源车辆购车补贴、运营补贴、充电站（桩）建设补贴等政策。
行动合法性核对
-/
def check_ff77a28c0f33_24 : Rule := ⟨"市、县级人民政府及有关部门", .lawful, "依法", "完善城市公共汽车客运的成品油价格补贴、新能源车辆购车补贴、运营补贴、充电站（桩）建设补贴等政策"⟩
theorem rule_ff77a28c0f33_24 (e : Evidence) :
    review check_ff77a28c0f33_24 e = .met ↔ fulfilled check_ff77a28c0f33_24 e :=
  met_iff check_ff77a28c0f33_24 e
example : tests check_ff77a28c0f33_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十五条（节选）　建设工程应当按照规划要求建设配套的环境卫生设施。
行动与明示依据核对
-/
def check_2b7615f24642_65 : Rule := ⟨"建设工程", .reference, "按照规划要求", "建设配套的环境卫生设施"⟩
theorem rule_2b7615f24642_65 (e : Evidence) :
    review check_2b7615f24642_65 e = .met ↔ fulfilled check_2b7615f24642_65 e :=
  met_iff check_2b7615f24642_65 e
example : tests check_2b7615f24642_65 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第九条（节选）　城市人民政府城市规划行政主管部门和城市绿化行政主管部门制定城市绿地系统规划，应当按照国家标准确定的绿化用地指标，
行动与明示依据核对
-/
def check_1639ddf492bc_9 : Rule := ⟨"城市人民政府城市规划行政主管部门和城市绿化行政主管部门制定城市绿地系统规划，", .reference, "按照国家标准", "确定的绿化用地指标"⟩
theorem rule_1639ddf492bc_9 (e : Evidence) :
    review check_1639ddf492bc_9 e = .met ↔ fulfilled check_1639ddf492bc_9 e :=
  met_iff check_1639ddf492bc_9 e
example : tests check_1639ddf492bc_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第六条（节选）　取得排污许可证的单位应当按照排污许可证载明的环境管理要求进行生产经营活动，
行动与明示依据核对
-/
def check_fe6e45bc579f_6 : Rule := ⟨"取得排污许可证的单位", .reference, "按照排污许可证载明的环境管理要求", "进行生产经营活动"⟩
theorem rule_fe6e45bc579f_6 (e : Evidence) :
    review check_fe6e45bc579f_6 e = .met ↔ fulfilled check_fe6e45bc579f_6 e :=
  met_iff check_fe6e45bc579f_6 e
example : tests check_fe6e45bc579f_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十四条（节选）　城镇排水管网覆盖范围内的村庄，应当逐步改造纳入城镇污水收集处理管理体系；
办理程度核对
-/
def check_77217e2e99d3_24 : Rule := ⟨"城镇排水管网覆盖范围内的村庄，", .quality, "逐步", "改造纳入城镇污水收集处理管理体系"⟩
theorem rule_77217e2e99d3_24 (e : Evidence) :
    review check_77217e2e99d3_24 e = .met ↔ fulfilled check_77217e2e99d3_24 e :=
  met_iff check_77217e2e99d3_24 e
example : tests check_77217e2e99d3_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十六条（节选）　村庄应当合理建设垃圾收集点、建筑垃圾堆放点、垃圾箱，
办理程度核对
-/
def check_77217e2e99d3_26 : Rule := ⟨"村庄", .quality, "合理", "建设垃圾收集点、建筑垃圾堆放点、垃圾箱"⟩
theorem rule_77217e2e99d3_26 (e : Evidence) :
    review check_77217e2e99d3_26 e = .met ↔ fulfilled check_77217e2e99d3_26 e :=
  met_iff check_77217e2e99d3_26 e
example : tests check_77217e2e99d3_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十四条（节选）　市和沿河县（区）人民政府应当限期实施雨、污水分流和污水截流改造工程；
行动时效性核对
-/
def check_f146e5a771be_14 : Rule := ⟨"市和沿河县（区）人民政府", .timing, "限期", "实施雨、污水分流和污水截流改造工程"⟩
theorem rule_f146e5a771be_14 (e : Evidence) :
    review check_f146e5a771be_14 e = .met ↔ fulfilled check_f146e5a771be_14 e :=
  met_iff check_f146e5a771be_14 e
example : tests check_f146e5a771be_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二十九条（节选）　在汛期，各单位应当优先保障滏阳河防汛抗洪工作在通信、交通、运输、电力、物资供应等方面的需要。
行动优先性核对
-/
def check_f146e5a771be_29 : Rule := ⟨"在汛期，各单位", .priority, "优先", "保障滏阳河防汛抗洪工作在通信、交通、运输、电力、物资供应等方面的需要"⟩
theorem rule_f146e5a771be_29 (e : Evidence) :
    review check_f146e5a771be_29 e = .met ↔ fulfilled check_f146e5a771be_29 e :=
  met_iff check_f146e5a771be_29 e
example : tests check_f146e5a771be_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第十五条（节选）　鼓励单位和个人依托跃峰渠自然和人文旅游资源开发旅游项目，跃峰渠管理机构应当依法提供便利。
行动合法性核对
-/
def check_caa4d2abf55d_15 : Rule := ⟨"鼓励单位和个人依托跃峰渠自然和人文旅游资源开发旅游项目，跃峰渠管理机构", .lawful, "依法", "提供便利"⟩
theorem rule_caa4d2abf55d_15 (e : Evidence) :
    review check_caa4d2abf55d_15 e = .met ↔ fulfilled check_caa4d2abf55d_15 e :=
  met_iff check_caa4d2abf55d_15 e
example : tests check_caa4d2abf55d_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
