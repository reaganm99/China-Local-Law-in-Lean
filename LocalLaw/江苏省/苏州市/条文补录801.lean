import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第七条（节选）　市文化（文物）主管部门负责文物、古建筑、古城墙和非物质文化遗产保护等的监督管理。
直接负责事项
-/
def check_f0485f73fb01_7 : Rule := ⟨.direct, "市文化（文物）主管部门", "文物、古建筑、古城墙和非物质文化遗产保护等的监督管理"⟩
theorem rule_f0485f73fb01_7 (x : Record) :
    assess check_f0485f73fb01_7 x = .missing ↔
      x.inScope check_f0485f73fb01_7.office check_f0485f73fb01_7.matter = .yes ∧
      allocation check_f0485f73fb01_7 x = .yes ∧ x.performed check_f0485f73fb01_7.office check_f0485f73fb01_7.matter = .no :=
  missing_iff _ _
example : tests check_f0485f73fb01_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五条（节选）　自然资源和规划部门负责乡村建设的土地管理、规划管理及其监督工作。
直接负责事项
-/
def check_c2dd2bc45fb5_5 : Rule := ⟨.direct, "自然资源和规划部门", "乡村建设的土地管理、规划管理及其监督工作"⟩
theorem rule_c2dd2bc45fb5_5 (x : Record) :
    assess check_c2dd2bc45fb5_5 x = .missing ↔
      x.inScope check_c2dd2bc45fb5_5.office check_c2dd2bc45fb5_5.matter = .yes ∧
      allocation check_c2dd2bc45fb5_5 x = .yes ∧ x.performed check_c2dd2bc45fb5_5.office check_c2dd2bc45fb5_5.matter = .no :=
  missing_iff _ _
example : tests check_c2dd2bc45fb5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五条（节选）　网信部门负责统筹协调人工智能的安全治理和相关监督管理工作。
直接负责事项
-/
def check_0bcad175eeac_5 : Rule := ⟨.direct, "网信部门", "统筹协调人工智能的安全治理和相关监督管理工作"⟩
theorem rule_0bcad175eeac_5 (x : Record) :
    assess check_0bcad175eeac_5 x = .missing ↔
      x.inScope check_0bcad175eeac_5.office check_0bcad175eeac_5.matter = .yes ∧
      allocation check_0bcad175eeac_5 x = .yes ∧ x.performed check_0bcad175eeac_5.office check_0bcad175eeac_5.matter = .no :=
  missing_iff _ _
example : tests check_0bcad175eeac_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第三条（节选）　市人民代表大会常务委员会代表议案工作机构负责统筹协调代表议案工作。
直接负责事项
-/
def check_7041f0cb600a_3 : Rule := ⟨.direct, "市人民代表大会常务委员会代表议案工作机构", "统筹协调代表议案工作"⟩
theorem rule_7041f0cb600a_3 (x : Record) :
    assess check_7041f0cb600a_3 x = .missing ↔
      x.inScope check_7041f0cb600a_3.office check_7041f0cb600a_3.matter = .yes ∧
      allocation check_7041f0cb600a_3 x = .yes ∧ x.performed check_7041f0cb600a_3.office check_7041f0cb600a_3.matter = .no :=
  missing_iff _ _
example : tests check_7041f0cb600a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第五条（节选）　发展和改革部门负责统筹和指导低空经济发展促进工作。
直接负责事项
-/
def check_5960372a926a_5 : Rule := ⟨.direct, "发展和改革部门", "统筹和指导低空经济发展促进工作"⟩
theorem rule_5960372a926a_5 (x : Record) :
    assess check_5960372a926a_5 x = .missing ↔
      x.inScope check_5960372a926a_5.office check_5960372a926a_5.matter = .yes ∧
      allocation check_5960372a926a_5 x = .yes ∧ x.performed check_5960372a926a_5.office check_5960372a926a_5.matter = .no :=
  missing_iff _ _
example : tests check_5960372a926a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第五条（节选）　交通运输主管部门负责本行政区域内公共汽车客运管理工作。
直接负责事项
-/
def check_b348a4d7de94_5 : Rule := ⟨.direct, "交通运输主管部门", "本行政区域内公共汽车客运管理工作"⟩
theorem rule_b348a4d7de94_5 (x : Record) :
    assess check_b348a4d7de94_5 x = .missing ↔
      x.inScope check_b348a4d7de94_5.office check_b348a4d7de94_5.matter = .yes ∧
      allocation check_b348a4d7de94_5 x = .yes ∧ x.performed check_b348a4d7de94_5.office check_b348a4d7de94_5.matter = .no :=
  missing_iff _ _
example : tests check_b348a4d7de94_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第二十一条（节选）　市交通运输主管部门负责授予首末站和线路走向均在市区范围内的线路运营权；
直接负责事项
-/
def check_b348a4d7de94_21 : Rule := ⟨.direct, "市交通运输主管部门", "授予首末站和线路走向均在市区范围内的线路运营权"⟩
theorem rule_b348a4d7de94_21 (x : Record) :
    assess check_b348a4d7de94_21 x = .missing ↔
      x.inScope check_b348a4d7de94_21.office check_b348a4d7de94_21.matter = .yes ∧
      allocation check_b348a4d7de94_21 x = .yes ∧ x.performed check_b348a4d7de94_21.office check_b348a4d7de94_21.matter = .no :=
  missing_iff _ _
example : tests check_b348a4d7de94_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十一条（节选）　市、县级市（区）公路管理机构负责辖区内国道、省道、县道的养护管理工作。
直接负责事项
-/
def check_730129860432_11 : Rule := ⟨.direct, "市、县级市（区）公路管理机构", "辖区内国道、省道、县道的养护管理工作"⟩
theorem rule_730129860432_11 (x : Record) :
    assess check_730129860432_11 x = .missing ↔
      x.inScope check_730129860432_11.office check_730129860432_11.matter = .yes ∧
      allocation check_730129860432_11 x = .yes ∧ x.performed check_730129860432_11.office check_730129860432_11.matter = .no :=
  missing_iff _ _
example : tests check_730129860432_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第四条（节选）　安监、公安、水利（水务）、农林（渔业）、园林和绿化、建设、旅游、环保、市容市政等行政管理部门应当按照各自职责，协同做好内河交通安全管理工作。
职责分工事项
-/
def check_633b3e8c3d07_4 : Rule := ⟨.allocated, "安监、公安、水利（水务）、农林（渔业）、园林和绿化、建设、旅游、环保、市容市政等行政管理部门", "协同做好内河交通安全管理工作"⟩
theorem rule_633b3e8c3d07_4 (x : Record) :
    assess check_633b3e8c3d07_4 x = .missing ↔
      x.inScope check_633b3e8c3d07_4.office check_633b3e8c3d07_4.matter = .yes ∧
      allocation check_633b3e8c3d07_4 x = .yes ∧ x.performed check_633b3e8c3d07_4.office check_633b3e8c3d07_4.matter = .no :=
  missing_iff _ _
example : tests check_633b3e8c3d07_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第五条（节选）　消防部门负责出租房屋居住安全涉及的消防管理工作。
直接负责事项
-/
def check_04ff206d1311_5 : Rule := ⟨.direct, "消防部门", "出租房屋居住安全涉及的消防管理工作"⟩
theorem rule_04ff206d1311_5 (x : Record) :
    assess check_04ff206d1311_5 x = .missing ↔
      x.inScope check_04ff206d1311_5.office check_04ff206d1311_5.matter = .yes ∧
      allocation check_04ff206d1311_5 x = .yes ∧ x.performed check_04ff206d1311_5.office check_04ff206d1311_5.matter = .no :=
  missing_iff _ _
example : tests check_04ff206d1311_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第五条（节选）　自然资源和规划部门负责本行政区域内保护古建筑的规划工作。
直接负责事项
-/
def check_f7da12695197_5 : Rule := ⟨.direct, "自然资源和规划部门", "本行政区域内保护古建筑的规划工作"⟩
theorem rule_f7da12695197_5 (x : Record) :
    assess check_f7da12695197_5 x = .missing ↔
      x.inScope check_f7da12695197_5.office check_f7da12695197_5.matter = .yes ∧
      allocation check_f7da12695197_5 x = .yes ∧ x.performed check_f7da12695197_5.office check_f7da12695197_5.matter = .no :=
  missing_iff _ _
example : tests check_f7da12695197_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第五条（节选）　城市管理行政主管部门负责本行政区域内的市容环卫管理工作。
直接负责事项
-/
def check_de15729894bf_5 : Rule := ⟨.direct, "城市管理行政主管部门", "本行政区域内的市容环卫管理工作"⟩
theorem rule_de15729894bf_5 (x : Record) :
    assess check_de15729894bf_5 x = .missing ↔
      x.inScope check_de15729894bf_5.office check_de15729894bf_5.matter = .yes ∧
      allocation check_de15729894bf_5 x = .yes ∧ x.performed check_de15729894bf_5.office check_de15729894bf_5.matter = .no :=
  missing_iff _ _
example : tests check_de15729894bf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第五条（节选）　自然资源和规划部门负责城市更新相关的国土空间规划、土地管理、不动产登记等工作。
直接负责事项
-/
def check_58fa8103b34b_5 : Rule := ⟨.direct, "自然资源和规划部门", "城市更新相关的国土空间规划、土地管理、不动产登记等工作"⟩
theorem rule_58fa8103b34b_5 (x : Record) :
    assess check_58fa8103b34b_5 x = .missing ↔
      x.inScope check_58fa8103b34b_5.office check_58fa8103b34b_5.matter = .yes ∧
      allocation check_58fa8103b34b_5 x = .yes ∧ x.performed check_58fa8103b34b_5.office check_58fa8103b34b_5.matter = .no :=
  missing_iff _ _
example : tests check_58fa8103b34b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第四条（节选）　市、县级市（区）城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_9df9532956e3_4 : Rule := ⟨.direct, "市、县级市（区）城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_9df9532956e3_4 (x : Record) :
    assess check_9df9532956e3_4 x = .missing ↔
      x.inScope check_9df9532956e3_4.office check_9df9532956e3_4.matter = .yes ∧
      allocation check_9df9532956e3_4 x = .yes ∧ x.performed check_9df9532956e3_4.office check_9df9532956e3_4.matter = .no :=
  missing_iff _ _
example : tests check_9df9532956e3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二条（节选）　其他有关行政管理部门按照各自的职责，做好文物保护工作。
职责分工事项
-/
def check_2e2051e25932_2 : Rule := ⟨.allocated, "其他有关行政管理部门", "做好文物保护工作"⟩
theorem rule_2e2051e25932_2 (x : Record) :
    assess check_2e2051e25932_2 x = .missing ↔
      x.inScope check_2e2051e25932_2.office check_2e2051e25932_2.matter = .yes ∧
      allocation check_2e2051e25932_2 x = .yes ∧ x.performed check_2e2051e25932_2.office check_2e2051e25932_2.matter = .no :=
  missing_iff _ _
example : tests check_2e2051e25932_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第五条（节选）　交通运输部门负责本行政区域客运出租汽车的监督管理工作。
直接负责事项
-/
def check_b777bb285ffe_5 : Rule := ⟨.direct, "交通运输部门", "本行政区域客运出租汽车的监督管理工作"⟩
theorem rule_b777bb285ffe_5 (x : Record) :
    assess check_b777bb285ffe_5 x = .missing ↔
      x.inScope check_b777bb285ffe_5.office check_b777bb285ffe_5.matter = .yes ∧
      allocation check_b777bb285ffe_5 x = .yes ∧ x.performed check_b777bb285ffe_5.office check_b777bb285ffe_5.matter = .no :=
  missing_iff _ _
example : tests check_b777bb285ffe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第五条（节选）　市市政设施行政主管部门负责本行政区域内市政设施的统一监督管理；
直接负责事项
-/
def check_8cac99031325_5 : Rule := ⟨.direct, "市市政设施行政主管部门", "本行政区域内市政设施的统一监督管理"⟩
theorem rule_8cac99031325_5 (x : Record) :
    assess check_8cac99031325_5 x = .missing ↔
      x.inScope check_8cac99031325_5.office check_8cac99031325_5.matter = .yes ∧
      allocation check_8cac99031325_5 x = .yes ∧ x.performed check_8cac99031325_5.office check_8cac99031325_5.matter = .no :=
  missing_iff _ _
example : tests check_8cac99031325_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三十三条（节选）　市政设施行政主管部门负责城市道路停车设施的统一使用管理。
直接负责事项
-/
def check_8cac99031325_33 : Rule := ⟨.direct, "市政设施行政主管部门", "城市道路停车设施的统一使用管理"⟩
theorem rule_8cac99031325_33 (x : Record) :
    assess check_8cac99031325_33 x = .missing ↔
      x.inScope check_8cac99031325_33.office check_8cac99031325_33.matter = .yes ∧
      allocation check_8cac99031325_33 x = .yes ∧ x.performed check_8cac99031325_33.office check_8cac99031325_33.matter = .no :=
  missing_iff _ _
example : tests check_8cac99031325_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十四条（节选）　市政设施行政主管部门负责地下管线工程及其占用的空间资源的综合协调和管理。
直接负责事项
-/
def check_8cac99031325_44 : Rule := ⟨.direct, "市政设施行政主管部门", "地下管线工程及其占用的空间资源的综合协调和管理"⟩
theorem rule_8cac99031325_44 (x : Record) :
    assess check_8cac99031325_44 x = .missing ↔
      x.inScope check_8cac99031325_44.office check_8cac99031325_44.matter = .yes ∧
      allocation check_8cac99031325_44 x = .yes ∧ x.performed check_8cac99031325_44.office check_8cac99031325_44.matter = .no :=
  missing_iff _ _
example : tests check_8cac99031325_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第三条（节选）　市和县级市、区各有关部门应当按照各自的职责，做好市民体育健身工作。
职责分工事项
-/
def check_36d476ebea05_3 : Rule := ⟨.allocated, "市和县级市、区各有关部门", "做好市民体育健身工作"⟩
theorem rule_36d476ebea05_3 (x : Record) :
    assess check_36d476ebea05_3 x = .missing ↔
      x.inScope check_36d476ebea05_3.office check_36d476ebea05_3.matter = .yes ∧
      allocation check_36d476ebea05_3 x = .yes ∧ x.performed check_36d476ebea05_3.office check_36d476ebea05_3.matter = .no :=
  missing_iff _ _
example : tests check_36d476ebea05_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第五条（节选）　市住房城乡建设部门负责本市行政区域内房屋使用安全的统一指导和综合监督管理。
直接负责事项
-/
def check_5d58f81c4c83_5 : Rule := ⟨.direct, "市住房城乡建设部门", "本市行政区域内房屋使用安全的统一指导和综合监督管理"⟩
theorem rule_5d58f81c4c83_5 (x : Record) :
    assess check_5d58f81c4c83_5 x = .missing ↔
      x.inScope check_5d58f81c4c83_5.office check_5d58f81c4c83_5.matter = .yes ∧
      allocation check_5d58f81c4c83_5 x = .yes ∧ x.performed check_5d58f81c4c83_5.office check_5d58f81c4c83_5.matter = .no :=
  missing_iff _ _
example : tests check_5d58f81c4c83_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第六条（节选）　发展改革、财政、住房和城乡建设、规划、市容市政（城管）、交通运输、农业、环保、卫生、气象、工商、质监、价格等有关部门按照各自职责，负责排水的相关管理工作。
职责分工事项
-/
def check_6104692c48a8_6 : Rule := ⟨.allocated, "发展改革、财政、住房和城乡建设、规划、市容市政（城管）、交通运输、农业、环保、卫生、气象、工商、质监、价格等有关部门", "负责排水的相关管理工作"⟩
theorem rule_6104692c48a8_6 (x : Record) :
    assess check_6104692c48a8_6 x = .missing ↔
      x.inScope check_6104692c48a8_6.office check_6104692c48a8_6.matter = .yes ∧
      allocation check_6104692c48a8_6 x = .yes ∧ x.performed check_6104692c48a8_6.office check_6104692c48a8_6.matter = .no :=
  missing_iff _ _
example : tests check_6104692c48a8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五条（节选）　网信部门负责统筹协调个人信息保护、网络数据安全和相关监督管理工作。
直接负责事项
-/
def check_d4fabcc0b2f3_5 : Rule := ⟨.direct, "网信部门", "统筹协调个人信息保护、网络数据安全和相关监督管理工作"⟩
theorem rule_d4fabcc0b2f3_5 (x : Record) :
    assess check_d4fabcc0b2f3_5 x = .missing ↔
      x.inScope check_d4fabcc0b2f3_5.office check_d4fabcc0b2f3_5.matter = .yes ∧
      allocation check_d4fabcc0b2f3_5 x = .yes ∧ x.performed check_d4fabcc0b2f3_5.office check_d4fabcc0b2f3_5.matter = .no :=
  missing_iff _ _
example : tests check_d4fabcc0b2f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第十条（节选）　市大数据主管部门负责依据国家和省有关要求制定公共数据资源目录编制规范。
直接负责事项
-/
def check_d4fabcc0b2f3_10 : Rule := ⟨.direct, "市大数据主管部门", "依据国家和省有关要求制定公共数据资源目录编制规范"⟩
theorem rule_d4fabcc0b2f3_10 (x : Record) :
    assess check_d4fabcc0b2f3_10 x = .missing ↔
      x.inScope check_d4fabcc0b2f3_10.office check_d4fabcc0b2f3_10.matter = .yes ∧
      allocation check_d4fabcc0b2f3_10 x = .yes ∧ x.performed check_d4fabcc0b2f3_10.office check_d4fabcc0b2f3_10.matter = .no :=
  missing_iff _ _
example : tests check_d4fabcc0b2f3_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第五条（节选）　市、县级市（区）旅游行政主管部门负责旅游市场开拓、旅游资源保护和开发的指导协调、旅游经济运行监测、旅游者合法权益保护和对旅游经营活动的监督管理等工作。
直接负责事项
-/
def check_9154d71e5356_5 : Rule := ⟨.direct, "市、县级市（区）旅游行政主管部门", "旅游市场开拓、旅游资源保护和开发的指导协调、旅游经济运行监测、旅游者合法权益保护和对旅游经营活动的监督管理等工作"⟩
theorem rule_9154d71e5356_5 (x : Record) :
    assess check_9154d71e5356_5 x = .missing ↔
      x.inScope check_9154d71e5356_5.office check_9154d71e5356_5.matter = .yes ∧
      allocation check_9154d71e5356_5 x = .yes ∧ x.performed check_9154d71e5356_5.office check_9154d71e5356_5.matter = .no :=
  missing_iff _ _
example : tests check_9154d71e5356_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第五条（节选）　有关行政主管部门应当在各自职责范围内做好昆曲保护工作。
职责分工事项
-/
def check_32129975602c_5 : Rule := ⟨.allocated, "有关行政主管部门", "做好昆曲保护工作"⟩
theorem rule_32129975602c_5 (x : Record) :
    assess check_32129975602c_5 x = .missing ↔
      x.inScope check_32129975602c_5.office check_32129975602c_5.matter = .yes ∧
      allocation check_32129975602c_5 x = .yes ∧ x.performed check_32129975602c_5.office check_32129975602c_5.matter = .no :=
  missing_iff _ _
example : tests check_32129975602c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第六条（节选）　工业和信息化部门负责组织协调、统筹实施和指导督促智能车联网产业发展促进工作。
直接负责事项
-/
def check_e722230d3549_6 : Rule := ⟨.direct, "工业和信息化部门", "组织协调、统筹实施和指导督促智能车联网产业发展促进工作"⟩
theorem rule_e722230d3549_6 (x : Record) :
    assess check_e722230d3549_6 x = .missing ↔
      x.inScope check_e722230d3549_6.office check_e722230d3549_6.matter = .yes ∧
      allocation check_e722230d3549_6 x = .yes ∧ x.performed check_e722230d3549_6.office check_e722230d3549_6.matter = .no :=
  missing_iff _ _
example : tests check_e722230d3549_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第五条（节选）　发展和改革、交通运输、住房和城乡建设、自然资源和规划、生态环境、城市管理、农业农村、文化广电和旅游、园林和绿化管理等部门按照各自职责，做好河道管理的相关工作。
职责分工事项
-/
def check_11feb2690c8f_5 : Rule := ⟨.allocated, "发展和改革、交通运输、住房和城乡建设、自然资源和规划、生态环境、城市管理、农业农村、文化广电和旅游、园林和绿化管理等部门", "做好河道管理的相关工作"⟩
theorem rule_11feb2690c8f_5 (x : Record) :
    assess check_11feb2690c8f_5 x = .missing ↔
      x.inScope check_11feb2690c8f_5.office check_11feb2690c8f_5.matter = .yes ∧
      allocation check_11feb2690c8f_5 x = .yes ∧ x.performed check_11feb2690c8f_5.office check_11feb2690c8f_5.matter = .no :=
  missing_iff _ _
example : tests check_11feb2690c8f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第四条（节选）　市、吴中区农业农村主管部门负责洞庭山碧螺春茶资源保护、品质提升、农产品地理标志和洞庭山碧螺春茶专用标识管理等工作；
直接负责事项
-/
def check_00c0b51e63f3_4 : Rule := ⟨.direct, "市、吴中区农业农村主管部门", "洞庭山碧螺春茶资源保护、品质提升、农产品地理标志和洞庭山碧螺春茶专用标识管理等工作"⟩
theorem rule_00c0b51e63f3_4 (x : Record) :
    assess check_00c0b51e63f3_4 x = .missing ↔
      x.inScope check_00c0b51e63f3_4.office check_00c0b51e63f3_4.matter = .yes ∧
      allocation check_00c0b51e63f3_4 x = .yes ∧ x.performed check_00c0b51e63f3_4.office check_00c0b51e63f3_4.matter = .no :=
  missing_iff _ _
example : tests check_00c0b51e63f3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第五条（节选）　市、县级市（区）人民政府其他有关部门在各自的职责范围内，依法做好消防工作。
职责分工事项
-/
def check_cc9c866624d6_5 : Rule := ⟨.allocated, "市、县级市（区）人民政府其他有关部门", "依法做好消防工作"⟩
theorem rule_cc9c866624d6_5 (x : Record) :
    assess check_cc9c866624d6_5 x = .missing ↔
      x.inScope check_cc9c866624d6_5.office check_cc9c866624d6_5.matter = .yes ∧
      allocation check_cc9c866624d6_5 x = .yes ∧ x.performed check_cc9c866624d6_5.office check_cc9c866624d6_5.matter = .no :=
  missing_iff _ _
example : tests check_cc9c866624d6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第七条（节选）　市、县级市（区）财政部门负责统筹协调本行政区域的生态补偿工作。
直接负责事项
-/
def check_e4caa582a66f_7 : Rule := ⟨.direct, "市、县级市（区）财政部门", "统筹协调本行政区域的生态补偿工作"⟩
theorem rule_e4caa582a66f_7 (x : Record) :
    assess check_e4caa582a66f_7 x = .missing ↔
      x.inScope check_e4caa582a66f_7.office check_e4caa582a66f_7.matter = .yes ∧
      allocation check_e4caa582a66f_7 x = .yes ∧ x.performed check_e4caa582a66f_7.office check_e4caa582a66f_7.matter = .no :=
  missing_iff _ _
example : tests check_e4caa582a66f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第七条（节选）　生态环境部门负责对生活垃圾处置污染环境防治的指导和监督。
直接负责事项
-/
def check_bf401be61809_7 : Rule := ⟨.direct, "生态环境部门", "对生活垃圾处置污染环境防治的指导和监督"⟩
theorem rule_bf401be61809_7 (x : Record) :
    assess check_bf401be61809_7 x = .missing ↔
      x.inScope check_bf401be61809_7.office check_bf401be61809_7.matter = .yes ∧
      allocation check_bf401be61809_7 x = .yes ∧ x.performed check_bf401be61809_7.office check_bf401be61809_7.matter = .no :=
  missing_iff _ _
example : tests check_bf401be61809_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第五条（节选）　特种设备安全监督管理部门负责电梯安全监督管理工作。
直接负责事项
-/
def check_e4260a4354b5_5 : Rule := ⟨.direct, "特种设备安全监督管理部门", "电梯安全监督管理工作"⟩
theorem rule_e4260a4354b5_5 (x : Record) :
    assess check_e4260a4354b5_5 x = .missing ↔
      x.inScope check_e4260a4354b5_5.office check_e4260a4354b5_5.matter = .yes ∧
      allocation check_e4260a4354b5_5 x = .yes ∧ x.performed check_e4260a4354b5_5.office check_e4260a4354b5_5.matter = .no :=
  missing_iff _ _
example : tests check_e4260a4354b5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第四条（节选）　发展和改革、教育、科学技术、工业和信息化、公安、司法行政、财政、人力资源和社会保障、商务、卫生健康、数据、金融监督管理、海关等部门按照各自职责做好知识产权保护与促进工作。
职责分工事项
-/
def check_8b84fdd07b63_4 : Rule := ⟨.allocated, "发展和改革、教育、科学技术、工业和信息化、公安、司法行政、财政、人力资源和社会保障、商务、卫生健康、数据、金融监督管理、海关等部门", "做好知识产权保护与促进工作"⟩
theorem rule_8b84fdd07b63_4 (x : Record) :
    assess check_8b84fdd07b63_4 x = .missing ↔
      x.inScope check_8b84fdd07b63_4.office check_8b84fdd07b63_4.matter = .yes ∧
      allocation check_8b84fdd07b63_4 x = .yes ∧ x.performed check_8b84fdd07b63_4.office check_8b84fdd07b63_4.matter = .no :=
  missing_iff _ _
example : tests check_8b84fdd07b63_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第四十二条（节选）　教育、民政、人力资源和社会保障等有关部门按照各自职责，定期对终身学习教育机构进行监督检查和评估。
职责分工事项
-/
def check_20e22f94e454_42 : Rule := ⟨.allocated, "教育、民政、人力资源和社会保障等有关部门", "定期对终身学习教育机构进行监督检查和评估"⟩
theorem rule_20e22f94e454_42 (x : Record) :
    assess check_20e22f94e454_42 x = .missing ↔
      x.inScope check_20e22f94e454_42.office check_20e22f94e454_42.matter = .yes ∧
      allocation check_20e22f94e454_42 x = .yes ∧ x.performed check_20e22f94e454_42.office check_20e22f94e454_42.matter = .no :=
  missing_iff _ _
example : tests check_20e22f94e454_42 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第五条（节选）　发展和改革、工业和信息化、自然资源和规划、住房和城乡建设、财政、农业农村、商务、市场监督管理、园林和绿化管理、城市管理等部门应当按照各自职责，做好节约用水的相关管理工作。
职责分工事项
-/
def check_768ada05973f_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、自然资源和规划、住房和城乡建设、财政、农业农村、商务、市场监督管理、园林和绿化管理、城市管理等部门", "做好节约用水的相关管理工作"⟩
theorem rule_768ada05973f_5 (x : Record) :
    assess check_768ada05973f_5 x = .missing ↔
      x.inScope check_768ada05973f_5.office check_768ada05973f_5.matter = .yes ∧
      allocation check_768ada05973f_5 x = .yes ∧ x.performed check_768ada05973f_5.office check_768ada05973f_5.matter = .no :=
  missing_iff _ _
example : tests check_768ada05973f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五条（节选）　自然资源和规划主管部门负责轨道交通规划实施的监督管理工作。
直接负责事项
-/
def check_b805f67a0e0e_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "轨道交通规划实施的监督管理工作"⟩
theorem rule_b805f67a0e0e_5 (x : Record) :
    assess check_b805f67a0e0e_5 x = .missing ↔
      x.inScope check_b805f67a0e0e_5.office check_b805f67a0e0e_5.matter = .yes ∧
      allocation check_b805f67a0e0e_5 x = .yes ∧ x.performed check_b805f67a0e0e_5.office check_b805f67a0e0e_5.matter = .no :=
  missing_iff _ _
example : tests check_b805f67a0e0e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第六条（节选）　公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_8c99fac24514_6 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_8c99fac24514_6 (x : Record) :
    assess check_8c99fac24514_6 x = .missing ↔
      x.inScope check_8c99fac24514_6.office check_8c99fac24514_6.matter = .yes ∧
      allocation check_8c99fac24514_6 x = .yes ∧ x.performed check_8c99fac24514_6.office check_8c99fac24514_6.matter = .no :=
  missing_iff _ _
example : tests check_8c99fac24514_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第三条（节选）　市、县级市交通运输主管部门负责本行政区域内道路运输的监督管理。
直接负责事项
-/
def check_03489d847355_3 : Rule := ⟨.direct, "市、县级市交通运输主管部门", "本行政区域内道路运输的监督管理"⟩
theorem rule_03489d847355_3 (x : Record) :
    assess check_03489d847355_3 x = .missing ↔
      x.inScope check_03489d847355_3.office check_03489d847355_3.matter = .yes ∧
      allocation check_03489d847355_3 x = .yes ∧ x.performed check_03489d847355_3.office check_03489d847355_3.matter = .no :=
  missing_iff _ _
example : tests check_03489d847355_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第六条（节选）　发展和改革、工业和信息化、自然资源和规划、住房和城乡建设、林业、交通运输、水务、农业农村、卫生健康、市场监督管理等部门在各自职责范围内对阳澄湖水源水质保护工作实施监督管理。
职责分工事项
-/
def check_82c769c05924_6 : Rule := ⟨.allocated, "发展和改革、工业和信息化、自然资源和规划、住房和城乡建设、林业、交通运输、水务、农业农村、卫生健康、市场监督管理等部门", "对阳澄湖水源水质保护工作实施监督管理"⟩
theorem rule_82c769c05924_6 (x : Record) :
    assess check_82c769c05924_6 x = .missing ↔
      x.inScope check_82c769c05924_6.office check_82c769c05924_6.matter = .yes ∧
      allocation check_82c769c05924_6 x = .yes ∧ x.performed check_82c769c05924_6.office check_82c769c05924_6.matter = .no :=
  missing_iff _ _
example : tests check_82c769c05924_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第十八条（节选）　林业部门负责保护区内湿地资源的监督管理。
直接负责事项
-/
def check_82c769c05924_18 : Rule := ⟨.direct, "林业部门", "保护区内湿地资源的监督管理"⟩
theorem rule_82c769c05924_18 (x : Record) :
    assess check_82c769c05924_18 x = .missing ↔
      x.inScope check_82c769c05924_18.office check_82c769c05924_18.matter = .yes ∧
      allocation check_82c769c05924_18 x = .yes ∧ x.performed check_82c769c05924_18.office check_82c769c05924_18.matter = .no :=
  missing_iff _ _
example : tests check_82c769c05924_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第六条（节选）　非物质文化遗产保护工作机构负责具体实施非物质文化遗产保护工作。
直接负责事项
-/
def check_188240b1d970_6 : Rule := ⟨.direct, "非物质文化遗产保护工作机构", "具体实施非物质文化遗产保护工作"⟩
theorem rule_188240b1d970_6 (x : Record) :
    assess check_188240b1d970_6 x = .missing ↔
      x.inScope check_188240b1d970_6.office check_188240b1d970_6.matter = .yes ∧
      allocation check_188240b1d970_6 x = .yes ∧ x.performed check_188240b1d970_6.office check_188240b1d970_6.matter = .no :=
  missing_iff _ _
example : tests check_188240b1d970_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
