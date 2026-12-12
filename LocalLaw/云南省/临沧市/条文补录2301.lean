import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第十三条（节选）　提请市人民代表大会及其常务委员会审议的地方性法规案，应当同时提出法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_fa6f03e0910b_13 : Rule := ⟨"提请市人民代表大会及其常务委员会审议的地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_fa6f03e0910b_13 (e : Evidence) :
    review check_fa6f03e0910b_13 e = .met ↔ fulfilled check_fa6f03e0910b_13 e :=
  met_iff check_fa6f03e0910b_13 e
example : tests check_fa6f03e0910b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处、农场管理委员会、村（居）民委员会所在地以及居住较为集中的村寨应当规划建设污水收集、处理设施，并保持正常运行。
并列行为核对
-/
def check_8ddda9670c42_16 : Rule := ⟨"乡（镇）人民政府、街道办事处、农场管理委员会、村（居）民委员会所在地以及居住较为集中的村寨", "规划建设污水收集、处理设施", .none, "保持正常运行"⟩
theorem rule_8ddda9670c42_16 (e : Evidence) :
    review check_8ddda9670c42_16 e = .met ↔ fulfilled check_8ddda9670c42_16 e :=
  met_iff check_8ddda9670c42_16 e
example : tests check_8ddda9670c42_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十七条（节选）　规模化畜禽养殖场（区）、畜禽屠宰场应当配套建设粪便和污水贮存、处理、利用设施，并保持正常运行。
并列行为核对
-/
def check_8ddda9670c42_17 : Rule := ⟨"规模化畜禽养殖场（区）、畜禽屠宰场", "配套建设粪便和污水贮存、处理、利用设施", .none, "保持正常运行"⟩
theorem rule_8ddda9670c42_17 (e : Evidence) :
    review check_8ddda9670c42_17 e = .met ↔ fulfilled check_8ddda9670c42_17 e :=
  met_iff check_8ddda9670c42_17 e
example : tests check_8ddda9670c42_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二十六条（节选）　运输建筑垃圾以及砂石、土方、渣土和其他散装物料应当对运输车辆采取封闭式防尘网遮盖、封闭、喷淋、围挡等措施，并按照规定时间、路线运送至指定地点。
并列行为核对
-/
def check_8ddda9670c42_26 : Rule := ⟨"运输建筑垃圾以及砂石、土方、渣土和其他散装物料", "对运输车辆采取封闭式防尘网遮盖、封闭、喷淋、围挡等措施", .none, "按照规定时间、路线运送至指定地点"⟩
theorem rule_8ddda9670c42_26 (e : Evidence) :
    review check_8ddda9670c42_26 e = .met ↔ fulfilled check_8ddda9670c42_26 e :=
  met_iff check_8ddda9670c42_26 e
example : tests check_8ddda9670c42_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第二十二条（节选）　用地单位应当按照城市绿化行政主管部门的意见，落实对树木的处置、保护措施，并接受城市绿化行政主管部门的监督。
并列行为核对
-/
def check_977cd93c1be2_22 : Rule := ⟨"用地单位", "按照城市绿化行政主管部门的意见，落实对树木的处置、保护措施", .none, "接受城市绿化行政主管部门的监督"⟩
theorem rule_977cd93c1be2_22 (e : Evidence) :
    review check_977cd93c1be2_22 e = .met ↔ fulfilled check_977cd93c1be2_22 e :=
  met_iff check_977cd93c1be2_22 e
example : tests check_977cd93c1be2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第十三条（节选）　取得河道采砂权的单位和个人，应当按照属地管理原则向县（区）人民政府水行政主管部门提出河道采砂申请，并依法办理河道采砂许可。
并列依据核对
-/
def check_6d735a5fd9fc_13 : Rule := ⟨"取得河道采砂权的单位和个人，", "按照属地管理原则向县（区）人民政府水行政主管部门提出河道采砂申请", .legalBasis "依法", "办理河道采砂许可"⟩
theorem rule_6d735a5fd9fc_13 (e : Evidence) :
    review check_6d735a5fd9fc_13 e = .met ↔ fulfilled check_6d735a5fd9fc_13 e :=
  met_iff check_6d735a5fd9fc_13 e
example : tests check_6d735a5fd9fc_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
