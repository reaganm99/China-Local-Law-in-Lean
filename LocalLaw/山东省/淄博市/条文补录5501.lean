import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十条（节选）　专利权人将专利权作价出资的，所占注册资本的比例由合作各方依法约定。
依法办理主体核对
-/
def check_c70014a067ec_20 : Rule := ⟨"专利权人将专利权作价出资的，所占注册资本的比例", "合作各方", .assigned, "约定"⟩
theorem rule_c70014a067ec_20 (e : Evidence) :
    review check_c70014a067ec_20 e = .confirmed ↔ verified check_c70014a067ec_20 e :=
  verified_iff check_c70014a067ec_20 e
example : tests check_c70014a067ec_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十六条（节选）　被请求人拒不撤离的，由市专利管理部门依法处理。
依法办理主体核对
-/
def check_c70014a067ec_26 : Rule := ⟨"被请求人拒不撤离的，", "市专利管理部门", .assigned, "处理"⟩
theorem rule_c70014a067ec_26 (e : Evidence) :
    review check_c70014a067ec_26 e = .confirmed ↔ verified check_c70014a067ec_26 e :=
  verified_iff check_c70014a067ec_26 e
example : tests check_c70014a067ec_26 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十七条（节选）　违反本办法第十二条规定，擅自改变已建成土地治理项目区土地用途的，由土地管理部门依法予以处罚。
依法办理主体核对
-/
def check_214e34e24580_17 : Rule := ⟨"违反本办法第十二条规定，擅自改变已建成土地治理项目区土地用途的，", "土地管理部门", .assigned, "予以处罚"⟩
theorem rule_214e34e24580_17 (e : Evidence) :
    review check_214e34e24580_17 e = .confirmed ↔ verified check_214e34e24580_17 e :=
  verified_iff check_214e34e24580_17 e
example : tests check_214e34e24580_17 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十四条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾分类投放义务，按照规定的时间、方式，将生活垃圾分类投放至指定地点或者指定收集容器、设施。
依法履行事项核对
-/
def check_a8d377d02356_24 : Rule := ⟨"", "产生生活垃圾的单位、家庭和个人", .duty, "履行生活垃圾分类投放义务，按照规定的时间、方式，将生活垃圾分类投放至指定地点或者指定收集容器、设施"⟩
theorem rule_a8d377d02356_24 (e : Evidence) :
    review check_a8d377d02356_24 e = .confirmed ↔ verified check_a8d377d02356_24 e :=
  verified_iff check_a8d377d02356_24 e
example : tests check_a8d377d02356_24 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四十七条（节选）　取水单位或者个人应当依法缴纳水资源费。
依法履行事项核对
-/
def check_dc53312064fc_47 : Rule := ⟨"", "取水单位或者个人", .duty, "缴纳水资源费"⟩
theorem rule_dc53312064fc_47 (e : Evidence) :
    review check_dc53312064fc_47 e = .confirmed ↔ verified check_dc53312064fc_47 e :=
  verified_iff check_dc53312064fc_47 e
example : tests check_dc53312064fc_47 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第二十条（节选）　违反有关矿产资源管理、环境保护、土地管理等法律法规规定的，由有关行政管理部门依法予以处罚。
依法办理主体核对
-/
def check_cf3ea7570375_20 : Rule := ⟨"违反有关矿产资源管理、环境保护、土地管理等法律法规规定的，", "有关行政管理部门", .assigned, "予以处罚"⟩
theorem rule_cf3ea7570375_20 (e : Evidence) :
    review check_cf3ea7570375_20 e = .confirmed ↔ verified check_cf3ea7570375_20 e :=
  verified_iff check_cf3ea7570375_20 e
example : tests check_cf3ea7570375_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十三条（节选）　行政复议机关应当依法办理行政复议案件，纠正违法或者不当行政行为；
依法履行事项核对
-/
def check_20d9fd2edc59_33 : Rule := ⟨"", "行政复议机关", .duty, "办理行政复议案件，纠正违法或者不当行政行为"⟩
theorem rule_20d9fd2edc59_33 (e : Evidence) :
    review check_20d9fd2edc59_33 e = .confirmed ↔ verified check_20d9fd2edc59_33 e :=
  verified_iff check_20d9fd2edc59_33 e
example : tests check_20d9fd2edc59_33 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
