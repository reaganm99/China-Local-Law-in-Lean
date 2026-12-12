import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七十四条（节选）　污染环境、破坏生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_725980c6b219_74 : Rule := ⟨"污染环境、破坏生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_725980c6b219_74 (e : Evidence) :
    review check_725980c6b219_74 e = .confirmed ↔ verified check_725980c6b219_74 e :=
  verified_iff check_725980c6b219_74 e
example : tests check_725980c6b219_74 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十一条（节选）　过半数的被征地农村集体经济组织成员认为征地补偿安置方案不符合法律法规的规定或者设区的市、县级人民政府认为确有必要的，由设区的市、县级人民政府依法组织听证，并根据法律法规的规定和听证会情况修改征地补偿安置方案。
依法办理主体核对
-/
def check_97e01ac587f5_31 : Rule := ⟨"过半数的被征地农村集体经济组织成员认为征地补偿安置方案不符合法律法规的规定或者设区的市、县级人民政府认为确有必要的，", "设区的市、县级人民政府", .assigned, "组织听证，并根据法律法规的规定和听证会情况修改征地补偿安置方案"⟩
theorem rule_97e01ac587f5_31 (e : Evidence) :
    review check_97e01ac587f5_31 e = .confirmed ↔ verified check_97e01ac587f5_31 e :=
  verified_iff check_97e01ac587f5_31 e
example : tests check_97e01ac587f5_31 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十一条（节选）　土地承包合同签订后，由县级以上人民政府依法向承包方颁发农村土地承包经营权证、草原使用权证或者林权证等证书，并登记造册，确认土地承包经营权。
依法办理主体核对
-/
def check_3f743455ffc4_11 : Rule := ⟨"土地承包合同签订后，", "县级以上人民政府", .assigned, "向承包方颁发农村土地承包经营权证、草原使用权证或者林权证等证书，并登记造册，确认土地承包经营权"⟩
theorem rule_3f743455ffc4_11 (e : Evidence) :
    review check_3f743455ffc4_11 e = .confirmed ↔ verified check_3f743455ffc4_11 e :=
  verified_iff check_3f743455ffc4_11 e
example : tests check_3f743455ffc4_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十二条（节选）　已承包的耕地实施退耕还林（还草）的，原承包关系不变，由县级以上人民政府依法变更其农村土地承包经营权证，发放林权证或者草原使用权证。
依法办理主体核对
-/
def check_3f743455ffc4_12 : Rule := ⟨"已承包的耕地实施退耕还林（还草）的，原承包关系不变，", "县级以上人民政府", .assigned, "变更其农村土地承包经营权证，发放林权证或者草原使用权证"⟩
theorem rule_3f743455ffc4_12 (e : Evidence) :
    review check_3f743455ffc4_12 e = .confirmed ↔ verified check_3f743455ffc4_12 e :=
  verified_iff check_3f743455ffc4_12 e
example : tests check_3f743455ffc4_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十九条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_d9776e78a871_19 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_d9776e78a871_19 (e : Evidence) :
    review check_d9776e78a871_19 e = .confirmed ↔ verified check_d9776e78a871_19 e :=
  verified_iff check_d9776e78a871_19 e
example : tests check_d9776e78a871_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第十二条（节选）　对列入国家强制回收名录的产品或者包装物，生产企业或者其委托的销售者及其他组织应当依法回收、利用或者无害化处置。
依法履行事项核对
-/
def check_a8790f13aa39_12 : Rule := ⟨"对列入国家强制回收名录的产品或者包装物，", "生产企业或者其委托的销售者及其他组织", .duty, "回收、利用或者无害化处置"⟩
theorem rule_a8790f13aa39_12 (e : Evidence) :
    review check_a8790f13aa39_12 e = .confirmed ↔ verified check_a8790f13aa39_12 e :=
  verified_iff check_a8790f13aa39_12 e
example : tests check_a8790f13aa39_12 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第二十四条（节选）　电网经营企业应当依法收购其电网覆盖范围内符合并网技术标准的清洁能源并网发电项目的上网电量。
依法履行事项核对
-/
def check_949359fca10f_24 : Rule := ⟨"", "电网经营企业", .duty, "收购其电网覆盖范围内符合并网技术标准的清洁能源并网发电项目的上网电量"⟩
theorem rule_949359fca10f_24 (e : Evidence) :
    review check_949359fca10f_24 e = .confirmed ↔ verified check_949359fca10f_24 e :=
  verified_iff check_949359fca10f_24 e
example : tests check_949359fca10f_24 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十条（节选）　执收单位或者受委托单位应当依法向社会公布征收的非税收入项目及其依据、范围、标准、期限、程序。
依法履行事项核对
-/
def check_a90a90ede142_10 : Rule := ⟨"", "执收单位或者受委托单位", .duty, "向社会公布征收的非税收入项目及其依据、范围、标准、期限、程序"⟩
theorem rule_a90a90ede142_10 (e : Evidence) :
    review check_a90a90ede142_10 e = .confirmed ↔ verified check_a90a90ede142_10 e :=
  verified_iff check_a90a90ede142_10 e
example : tests check_a90a90ede142_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
