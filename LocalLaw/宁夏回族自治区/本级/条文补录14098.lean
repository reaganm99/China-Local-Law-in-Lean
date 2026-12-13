import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十五条（节选）　县级以上人民政府应当加强体育运动学校、业余体校和体育传统特色学校建设，
加强工作力度核对
-/
def check_d998ad322815_25 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "体育运动学校、业余体校和体育传统特色学校建设"⟩
theorem rule_d998ad322815_25 (e : Evidence) :
    review check_d998ad322815_25 e = .met ↔ fulfilled check_d998ad322815_25 e :=
  met_iff check_d998ad322815_25 e
example : tests check_d998ad322815_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十一条（节选）　县级以上人民政府体育行政部门应当支持具备条件的竞技体育项目市场化、职业化发展，
支持职责核对
-/
def check_d998ad322815_31 : Rule := ⟨"县级以上人民政府体育行政部门", .assistance, "支持", "具备条件的竞技体育项目市场化、职业化发展"⟩
theorem rule_d998ad322815_31 (e : Evidence) :
    review check_d998ad322815_31 e = .met ↔ fulfilled check_d998ad322815_31 e :=
  met_iff check_d998ad322815_31 e
example : tests check_d998ad322815_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十六条（节选）　县级以上人民政府应当统筹开发区发展与安全，
统筹职责核对
-/
def check_85dc92405fb4_26 : Rule := ⟨"县级以上人民政府", .coordination, "统筹", "开发区发展与安全"⟩
theorem rule_85dc92405fb4_26 (e : Evidence) :
    review check_85dc92405fb4_26 e = .met ↔ fulfilled check_85dc92405fb4_26 e :=
  met_iff check_85dc92405fb4_26 e
example : tests check_85dc92405fb4_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十五条（节选）　自治区人民政府有关部门应当统筹建设全区人口、法人、自然资源、电子证照等基础数据库，
统筹职责核对
-/
def check_a517d136b85e_15 : Rule := ⟨"自治区人民政府有关部门", .coordination, "统筹", "建设全区人口、法人、自然资源、电子证照等基础数据库"⟩
theorem rule_a517d136b85e_15 (e : Evidence) :
    review check_a517d136b85e_15 e = .met ↔ fulfilled check_a517d136b85e_15 e :=
  met_iff check_a517d136b85e_15 e
example : tests check_a517d136b85e_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十三条（节选）　县级以上人民政府应当加强人工影响天气工作的领导和协调，
加强工作力度核对
-/
def check_3041c040a94d_13 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "人工影响天气工作的领导和协调"⟩
theorem rule_3041c040a94d_13 (e : Evidence) :
    review check_3041c040a94d_13 e = .met ↔ fulfilled check_3041c040a94d_13 e :=
  met_iff check_3041c040a94d_13 e
example : tests check_3041c040a94d_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十四条（节选）　县级以上人民政府应当加强河湖在线监测能力建设，
加强工作力度核对
-/
def check_2bc87f90eaa3_24 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "河湖在线监测能力建设"⟩
theorem rule_2bc87f90eaa3_24 (e : Evidence) :
    review check_2bc87f90eaa3_24 e = .met ↔ fulfilled check_2bc87f90eaa3_24 e :=
  met_iff check_2bc87f90eaa3_24 e
example : tests check_2bc87f90eaa3_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五条（节选）　县级以上人民政府应当加强社会信用工作，
加强工作力度核对
-/
def check_54615066a49c_5 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "社会信用工作"⟩
theorem rule_54615066a49c_5 (e : Evidence) :
    review check_54615066a49c_5 e = .met ↔ fulfilled check_54615066a49c_5 e :=
  met_iff check_54615066a49c_5 e
example : tests check_54615066a49c_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当加强农作物新品种的保护、利用和推广，
加强工作力度核对
-/
def check_35c773aaf66f_13 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "加强", "农作物新品种的保护、利用和推广"⟩
theorem rule_35c773aaf66f_13 (e : Evidence) :
    review check_35c773aaf66f_13 e = .met ↔ fulfilled check_35c773aaf66f_13 e :=
  met_iff check_35c773aaf66f_13 e
example : tests check_35c773aaf66f_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十八条（节选）　县级以上人民政府及其相关部门应当加强见义勇为人员及其近亲属的合法权益保护工作，
加强工作力度核对
-/
def check_d13b2347e786_18 : Rule := ⟨"县级以上人民政府及其相关部门", .strengthen, "加强", "见义勇为人员及其近亲属的合法权益保护工作"⟩
theorem rule_d13b2347e786_18 (e : Evidence) :
    review check_d13b2347e786_18 e = .met ↔ fulfilled check_d13b2347e786_18 e :=
  met_iff check_d13b2347e786_18 e
example : tests check_d13b2347e786_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十九条（节选）　产区所在地县级以上人民政府应当加强对葡萄酒产业的扶持，
加强工作力度核对
-/
def check_c53e3c463fea_39 : Rule := ⟨"产区所在地县级以上人民政府", .strengthen, "加强", "对葡萄酒产业的扶持"⟩
theorem rule_c53e3c463fea_39 (e : Evidence) :
    review check_c53e3c463fea_39 e = .met ↔ fulfilled check_c53e3c463fea_39 e :=
  met_iff check_c53e3c463fea_39 e
example : tests check_c53e3c463fea_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十一条（节选）　长城所在地县级以上人民政府及其有关部门应当组织开展国际、国内合作与交流，
组织开展职责核对
-/
def check_0653c7d0b8f3_31 : Rule := ⟨"长城所在地县级以上人民政府及其有关部门", .combined, "组织开展", "国际、国内合作与交流"⟩
theorem rule_0653c7d0b8f3_31 (e : Evidence) :
    review check_0653c7d0b8f3_31 e = .met ↔ fulfilled check_0653c7d0b8f3_31 e :=
  met_iff check_0653c7d0b8f3_31 e
example : tests check_0653c7d0b8f3_31 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十六条（节选）　各级人民政府应当鼓励和支持单位、个人在适宜开发利用的沙化土地区域开发沙化土地资源，
鼓励支持职责核对
-/
def check_e821804081ee_36 : Rule := ⟨"各级人民政府", .combined, "鼓励和支持", "单位、个人在适宜开发利用的沙化土地区域开发沙化土地资源"⟩
theorem rule_e821804081ee_36 (e : Evidence) :
    review check_e821804081ee_36 e = .met ↔ fulfilled check_e821804081ee_36 e :=
  met_iff check_e821804081ee_36 e
example : tests check_e821804081ee_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
