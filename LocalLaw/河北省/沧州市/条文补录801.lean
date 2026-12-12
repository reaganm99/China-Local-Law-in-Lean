import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第六条（节选）　公安机关交通主管部门负责城市公共停车场、建筑物配建公共停车场及道路停车泊位使用的监督管理和机动车停放秩序管理工作。
直接负责事项
-/
def check_86ce3c6480e9_6 : Rule := ⟨.direct, "公安机关交通主管部门", "城市公共停车场、建筑物配建公共停车场及道路停车泊位使用的监督管理和机动车停放秩序管理工作"⟩
theorem rule_86ce3c6480e9_6 (x : Record) :
    assess check_86ce3c6480e9_6 x = .missing ↔
      x.inScope check_86ce3c6480e9_6.office check_86ce3c6480e9_6.matter = .yes ∧
      allocation check_86ce3c6480e9_6 x = .yes ∧ x.performed check_86ce3c6480e9_6.office check_86ce3c6480e9_6.matter = .no :=
  missing_iff _ _
example : tests check_86ce3c6480e9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第五条（节选）　市、黄骅市人民政府林业草原主管部门负责南大港湿地资源及其开发利用的监督管理、湿地保护规划的编制、湿地生态保护修复等工作。
直接负责事项
-/
def check_cfa38e4c2242_5 : Rule := ⟨.direct, "市、黄骅市人民政府林业草原主管部门", "南大港湿地资源及其开发利用的监督管理、湿地保护规划的编制、湿地生态保护修复等工作"⟩
theorem rule_cfa38e4c2242_5 (x : Record) :
    assess check_cfa38e4c2242_5 x = .missing ↔
      x.inScope check_cfa38e4c2242_5.office check_cfa38e4c2242_5.matter = .yes ∧
      allocation check_cfa38e4c2242_5 x = .yes ∧ x.performed check_cfa38e4c2242_5.office check_cfa38e4c2242_5.matter = .no :=
  missing_iff _ _
example : tests check_cfa38e4c2242_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内地下水污染防治监督管理工作。
直接负责事项
-/
def check_f5e44d2c5062_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内地下水污染防治监督管理工作"⟩
theorem rule_f5e44d2c5062_5 (x : Record) :
    assess check_f5e44d2c5062_5 x = .missing ↔
      x.inScope check_f5e44d2c5062_5.office check_f5e44d2c5062_5.matter = .yes ∧
      allocation check_f5e44d2c5062_5 x = .yes ∧ x.performed check_f5e44d2c5062_5.office check_f5e44d2c5062_5.matter = .no :=
  missing_iff _ _
example : tests check_f5e44d2c5062_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第三条（节选）　市、县级人民政府交通运输主管部门负责本行政区域内的城市公共汽车客运管理工作。
直接负责事项
-/
def check_d18274ccfc10_3 : Rule := ⟨.direct, "市、县级人民政府交通运输主管部门", "本行政区域内的城市公共汽车客运管理工作"⟩
theorem rule_d18274ccfc10_3 (x : Record) :
    assess check_d18274ccfc10_3 x = .missing ↔
      x.inScope check_d18274ccfc10_3.office check_d18274ccfc10_3.matter = .yes ∧
      allocation check_d18274ccfc10_3 x = .yes ∧ x.performed check_d18274ccfc10_3.office check_d18274ccfc10_3.matter = .no :=
  missing_iff _ _
example : tests check_d18274ccfc10_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第四条（节选）　市人民政府城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_aa8f62a46f6d_4 : Rule := ⟨.direct, "市人民政府城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_aa8f62a46f6d_4 (x : Record) :
    assess check_aa8f62a46f6d_4 x = .missing ↔
      x.inScope check_aa8f62a46f6d_4.office check_aa8f62a46f6d_4.matter = .yes ∧
      allocation check_aa8f62a46f6d_4 x = .yes ∧ x.performed check_aa8f62a46f6d_4.office check_aa8f62a46f6d_4.matter = .no :=
  missing_iff _ _
example : tests check_aa8f62a46f6d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第三条（节选）　其他有关部门在各自职责范围内实施大气污染防治的监督管理。
职责分工事项
-/
def check_c1b8c3268ce2_3 : Rule := ⟨.allocated, "其他有关部门", "实施大气污染防治的监督管理"⟩
theorem rule_c1b8c3268ce2_3 (x : Record) :
    assess check_c1b8c3268ce2_3 x = .missing ↔
      x.inScope check_c1b8c3268ce2_3.office check_c1b8c3268ce2_3.matter = .yes ∧
      allocation check_c1b8c3268ce2_3 x = .yes ∧ x.performed check_c1b8c3268ce2_3.office check_c1b8c3268ce2_3.matter = .no :=
  missing_iff _ _
example : tests check_c1b8c3268ce2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第七条（节选）　自然资源和规划、住房和城乡建设、生态环境、水务、气象、交通运输、农业农村、城市管理等部门应当按照各自职责，协同做好大运河文化遗产保护的相关工作。
职责分工事项
-/
def check_123e0dc55969_7 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、生态环境、水务、气象、交通运输、农业农村、城市管理等部门", "协同做好大运河文化遗产保护的相关工作"⟩
theorem rule_123e0dc55969_7 (x : Record) :
    assess check_123e0dc55969_7 x = .missing ↔
      x.inScope check_123e0dc55969_7.office check_123e0dc55969_7.matter = .yes ∧
      allocation check_123e0dc55969_7 x = .yes ∧ x.performed check_123e0dc55969_7.office check_123e0dc55969_7.matter = .no :=
  missing_iff _ _
example : tests check_123e0dc55969_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第三条（节选）　市邮政管理部门负责本市快递业的监督管理工作。
直接负责事项
-/
def check_0f20c2466ad0_3 : Rule := ⟨.direct, "市邮政管理部门", "本市快递业的监督管理工作"⟩
theorem rule_0f20c2466ad0_3 (x : Record) :
    assess check_0f20c2466ad0_3 x = .missing ↔
      x.inScope check_0f20c2466ad0_3.office check_0f20c2466ad0_3.matter = .yes ∧
      allocation check_0f20c2466ad0_3 x = .yes ∧ x.performed check_0f20c2466ad0_3.office check_0f20c2466ad0_3.matter = .no :=
  missing_iff _ _
example : tests check_0f20c2466ad0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第四条（节选）　特种设备安全监督管理部门负责对本行政区域内的电梯安全实施监督管理。
直接负责事项
-/
def check_729e86370a9c_4 : Rule := ⟨.direct, "特种设备安全监督管理部门", "对本行政区域内的电梯安全实施监督管理"⟩
theorem rule_729e86370a9c_4 (x : Record) :
    assess check_729e86370a9c_4 x = .missing ↔
      x.inScope check_729e86370a9c_4.office check_729e86370a9c_4.matter = .yes ∧
      allocation check_729e86370a9c_4 x = .yes ∧ x.performed check_729e86370a9c_4.office check_729e86370a9c_4.matter = .no :=
  missing_iff _ _
example : tests check_729e86370a9c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第七条（节选）　环境卫生主管部门负责本行政区域内餐厨垃圾相关监督管理工作。
直接负责事项
-/
def check_5d81d5b50af1_7 : Rule := ⟨.direct, "环境卫生主管部门", "本行政区域内餐厨垃圾相关监督管理工作"⟩
theorem rule_5d81d5b50af1_7 (x : Record) :
    assess check_5d81d5b50af1_7 x = .missing ↔
      x.inScope check_5d81d5b50af1_7.office check_5d81d5b50af1_7.matter = .yes ∧
      allocation check_5d81d5b50af1_7 x = .yes ∧ x.performed check_5d81d5b50af1_7.office check_5d81d5b50af1_7.matter = .no :=
  missing_iff _ _
example : tests check_5d81d5b50af1_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第十九条（节选）　市、县级环境卫生主管部门负责组织开展餐厨垃圾资源化、无害化处理工作。
直接负责事项
-/
def check_5d81d5b50af1_19 : Rule := ⟨.direct, "市、县级环境卫生主管部门", "组织开展餐厨垃圾资源化、无害化处理工作"⟩
theorem rule_5d81d5b50af1_19 (x : Record) :
    assess check_5d81d5b50af1_19 x = .missing ↔
      x.inScope check_5d81d5b50af1_19.office check_5d81d5b50af1_19.matter = .yes ∧
      allocation check_5d81d5b50af1_19 x = .yes ∧ x.performed check_5d81d5b50af1_19.office check_5d81d5b50af1_19.matter = .no :=
  missing_iff _ _
example : tests check_5d81d5b50af1_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
