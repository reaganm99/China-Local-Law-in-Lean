import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十条（节选）　选举结果由本级选举委员会依法确定是否有效，并予以宣布。
依法办理主体核对
-/
def check_9ec180083ac7_50 : Rule := ⟨"选举结果", "本级选举委员会", .assigned, "确定是否有效，并予以宣布"⟩
theorem rule_9ec180083ac7_50 (e : Evidence) :
    review check_9ec180083ac7_50 e = .confirmed ↔ verified check_9ec180083ac7_50 e :=
  verified_iff check_9ec180083ac7_50 e
example : tests check_9ec180083ac7_50 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四十六条（节选）　司法鉴定机构违反司法鉴定服务收费标准收取鉴定费用的，由价格主管部门依法给予处罚。
依法办理主体核对
-/
def check_e4ea9ff0f7c0_46 : Rule := ⟨"司法鉴定机构违反司法鉴定服务收费标准收取鉴定费用的，", "价格主管部门", .assigned, "给予处罚"⟩
theorem rule_e4ea9ff0f7c0_46 (e : Evidence) :
    review check_e4ea9ff0f7c0_46 e = .confirmed ↔ verified check_e4ea9ff0f7c0_46 e :=
  verified_iff check_e4ea9ff0f7c0_46 e
example : tests check_e4ea9ff0f7c0_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第三十七条（节选）　村民委员会、村经济合作社及其负责人在土地整治活动中收受贿赂或者谋取其他非法利益的，由县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处依法处理。
依法办理主体核对
-/
def check_0c33a0f57465_37 : Rule := ⟨"村民委员会、村经济合作社及其负责人在土地整治活动中收受贿赂或者谋取其他非法利益的，", "县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处", .assigned, "处理"⟩
theorem rule_0c33a0f57465_37 (e : Evidence) :
    review check_0c33a0f57465_37 e = .confirmed ↔ verified check_0c33a0f57465_37 e :=
  verified_iff check_0c33a0f57465_37 e
example : tests check_0c33a0f57465_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十二条（节选）　违法批准出让国有土地使用权的，批准文件无效，对有关责任人员按管理权限给予行政处分，占用的土地由土地管理部门依法处理。
依法办理主体核对
-/
def check_148161758c79_32 : Rule := ⟨"违法批准出让国有土地使用权的，批准文件无效，对有关责任人员按管理权限给予行政处分，占用的土地", "土地管理部门", .assigned, "处理"⟩
theorem rule_148161758c79_32 (e : Evidence) :
    review check_148161758c79_32 e = .confirmed ↔ verified check_148161758c79_32 e :=
  verified_iff check_148161758c79_32 e
example : tests check_148161758c79_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当依法为地方金融组织开展相关抵（质）押融资业务提供便利，及时为其办理抵（质）押登记；
依法履行事项核对
-/
def check_2aa226d2ee0f_37 : Rule := ⟨"", "县级以上人民政府及其有关部门", .duty, "为地方金融组织开展相关抵（质）押融资业务提供便利，及时为其办理抵（质）押登记"⟩
theorem rule_2aa226d2ee0f_37 (e : Evidence) :
    review check_2aa226d2ee0f_37 e = .confirmed ↔ verified check_2aa226d2ee0f_37 e :=
  verified_iff check_2aa226d2ee0f_37 e
example : tests check_2aa226d2ee0f_37 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十三条（节选）　有多个业主的，由相关业主依法表决确定项目实施主体；
依法办理主体核对
-/
def check_a369c3f6ba6e_13 : Rule := ⟨"有多个业主的，", "相关业主", .assigned, "表决确定项目实施主体"⟩
theorem rule_a369c3f6ba6e_13 (e : Evidence) :
    review check_a369c3f6ba6e_13 e = .confirmed ↔ verified check_a369c3f6ba6e_13 e :=
  verified_iff check_a369c3f6ba6e_13 e
example : tests check_a369c3f6ba6e_13 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第五条（节选）　失业保险费由税务机关依法征缴。
依法办理主体核对
-/
def check_42b2993ab379_5 : Rule := ⟨"失业保险费", "税务机关", .assigned, "征缴"⟩
theorem rule_42b2993ab379_5 (e : Evidence) :
    review check_42b2993ab379_5 e = .confirmed ↔ verified check_42b2993ab379_5 e :=
  verified_iff check_42b2993ab379_5 e
example : tests check_42b2993ab379_5 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
