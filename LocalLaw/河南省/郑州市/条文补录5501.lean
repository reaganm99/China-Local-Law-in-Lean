import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十七条（节选）　有关部门应当依法进行查处。
依法履行事项核对
-/
def check_61601bbe5521_67 : Rule := ⟨"", "有关部门", .duty, "进行查处"⟩
theorem rule_61601bbe5521_67 (e : Evidence) :
    review check_61601bbe5521_67 e = .confirmed ↔ verified check_61601bbe5521_67 e :=
  verified_iff check_61601bbe5521_67 e
example : tests check_61601bbe5521_67 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十六条（节选）　无法协商一致，涉及业主共同决定事项的，由业主依法表决确定实施主体。
依法办理主体核对
-/
def check_acfc08276f16_16 : Rule := ⟨"无法协商一致，涉及业主共同决定事项的，", "业主", .assigned, "表决确定实施主体"⟩
theorem rule_acfc08276f16_16 (e : Evidence) :
    review check_acfc08276f16_16 e = .confirmed ↔ verified check_acfc08276f16_16 e :=
  verified_iff check_acfc08276f16_16 e
example : tests check_acfc08276f16_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十六条（节选）　建设单位、勘察单位、设计单位、施工单位和监理单位等违反相关法律、法规或者建设项目管理规定的，由有关行政主管部门依法作出处理，并将其违法违规行为录入信用信息，纳入失信名单。
依法办理主体核对
-/
def check_e6eb2030c465_36 : Rule := ⟨"建设单位、勘察单位、设计单位、施工单位和监理单位等违反相关法律、法规或者建设项目管理规定的，", "有关行政主管部门", .assigned, "作出处理，并将其违法违规行为录入信用信息，纳入失信名单"⟩
theorem rule_e6eb2030c465_36 (e : Evidence) :
    review check_e6eb2030c465_36 e = .confirmed ↔ verified check_e6eb2030c465_36 e :=
  verified_iff check_e6eb2030c465_36 e
example : tests check_e6eb2030c465_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第十三条（节选）　被没收的非法客运经营车辆和物品，由市交通运输行政主管部门依法上缴财政。
依法办理主体核对
-/
def check_655318b15074_13 : Rule := ⟨"被没收的非法客运经营车辆和物品，", "市交通运输行政主管部门", .assigned, "上缴财政"⟩
theorem rule_655318b15074_13 (e : Evidence) :
    review check_655318b15074_13 e = .confirmed ↔ verified check_655318b15074_13 e :=
  verified_iff check_655318b15074_13 e
example : tests check_655318b15074_13 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
