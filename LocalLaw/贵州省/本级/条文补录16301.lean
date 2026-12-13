import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第六十七条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的；（二）挪用中医药事业发展经费的；
按引导语核对前两项的归属
-/
def check_4702428dd60a_67 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，有下列行为之一，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分", .member, "擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "挪用中医药事业发展经费的"⟩
theorem rule_4702428dd60a_67 (e : Evidence) (i : Position) :
    review check_4702428dd60a_67 e i = .listed ↔
    e.applies check_4702428dd60a_67 i (words check_4702428dd60a_67 i) = .yes ∧
    e.fact check_4702428dd60a_67 i (words check_4702428dd60a_67 i) = .yes :=
  positive_iff check_4702428dd60a_67 e i
example : tests check_4702428dd60a_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第六十七条（节选）　学校有下列情形之一的，由县级人民政府教育行政部门责令限期整改，有违规收费的，退还所收费用；有违法所得的，没收违法所得；情节严重或者逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反免试入学规定招收学生的；（二）未按照规定公布接收学生结果的；
按引导语核对前两项的归属
-/
def check_a3325c4dc336_67 : Rule :=
  ⟨"学校有下列情形之一的，由县级人民政府教育行政部门责令限期整改，有违规收费的，退还所收费用；有违法所得的，没收违法所得；情节严重或者逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "违反免试入学规定招收学生的", "未按照规定公布接收学生结果的"⟩
theorem rule_a3325c4dc336_67 (e : Evidence) (i : Position) :
    review check_a3325c4dc336_67 e i = .listed ↔
    e.applies check_a3325c4dc336_67 i (words check_a3325c4dc336_67 i) = .yes ∧
    e.fact check_a3325c4dc336_67 i (words check_a3325c4dc336_67 i) = .yes :=
  positive_iff check_a3325c4dc336_67 e i
example : tests check_a3325c4dc336_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第八十四条（节选）　本条例下列用语的含义：（一）本条例所称乌江干流，是指乌江源头威宁县盐仓镇营洞村至沿河县洪渡镇，流经毕节市、六盘水市、安顺市、贵阳市、遵义市、黔南州、铜仁市的乌江主河段。（二）本条例所称乌江支流，是指直接或者间接流入乌江干流的河流。
按引导语核对前两项的归属
-/
def check_560d0390d2af_84 : Rule :=
  ⟨"本条例下列用语的含义", .member, "本条例所称乌江干流，是指乌江源头威宁县盐仓镇营洞村至沿河县洪渡镇，流经毕节市、六盘水市、安顺市、贵阳市、遵义市、黔南州、铜仁市的乌江主河段", "本条例所称乌江支流，是指直接或者间接流入乌江干流的河流"⟩
theorem rule_560d0390d2af_84 (e : Evidence) (i : Position) :
    review check_560d0390d2af_84 e i = .listed ↔
    e.applies check_560d0390d2af_84 i (words check_560d0390d2af_84 i) = .yes ∧
    e.fact check_560d0390d2af_84 i (words check_560d0390d2af_84 i) = .yes :=
  positive_iff check_560d0390d2af_84 e i
example : tests check_560d0390d2af_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第四十条（节选）　各级人民政府应当采取以下措施，保护传承和发展乡村文化：（一）加强对历史文化名镇名村、传统村落、少数民族特色村寨、具有重要保护价值的集中连片梯田，以及传统民居、古树名木、文物古迹的保护，开展保护状况监测和评估，采取措施防御和减轻火灾、洪水、山体滑坡等灾害；（二）加强对古茶树与茶文化系统、稻鱼鸭复合系统、杉木传统种植与管理系统、屯堡农业系统等重要农业文化遗产的挖掘、传承和利用；
按引导语核对前两项义务
-/
def check_3d4c7a530326_40 : Rule :=
  ⟨"各级人民政府应当采取以下措施，保护传承和发展乡村文化", .must, "加强对历史文化名镇名村、传统村落、少数民族特色村寨、具有重要保护价值的集中连片梯田，以及传统民居、古树名木、文物古迹的保护，开展保护状况监测和评估，采取措施防御和减轻火灾、洪水、山体滑坡等灾害", "加强对古茶树与茶文化系统、稻鱼鸭复合系统、杉木传统种植与管理系统、屯堡农业系统等重要农业文化遗产的挖掘、传承和利用"⟩
theorem rule_3d4c7a530326_40 (e : Evidence) (i : Position) :
    review check_3d4c7a530326_40 e i = .fulfilled ↔
    e.applies check_3d4c7a530326_40 i (words check_3d4c7a530326_40 i) = .yes ∧
    e.fact check_3d4c7a530326_40 i (words check_3d4c7a530326_40 i) = .yes :=
  positive_iff check_3d4c7a530326_40 e i
example : tests check_3d4c7a530326_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第七十一条（节选）　本条例下列用语的含义：（一）三落实一巩固，是指责任落实、政策落实、工作落实和巩固拓展脱贫攻坚成果。（二）两不愁三保障，是指不愁吃、不愁穿，义务教育、基本医疗和住房安全有保障。
按引导语核对前两项的归属
-/
def check_3d4c7a530326_71 : Rule :=
  ⟨"本条例下列用语的含义", .member, "三落实一巩固，是指责任落实、政策落实、工作落实和巩固拓展脱贫攻坚成果", "两不愁三保障，是指不愁吃、不愁穿，义务教育、基本医疗和住房安全有保障"⟩
theorem rule_3d4c7a530326_71 (e : Evidence) (i : Position) :
    review check_3d4c7a530326_71 e i = .listed ↔
    e.applies check_3d4c7a530326_71 i (words check_3d4c7a530326_71 i) = .yes ∧
    e.fact check_3d4c7a530326_71 i (words check_3d4c7a530326_71 i) = .yes :=
  positive_iff check_3d4c7a530326_71 e i
example : tests check_3d4c7a530326_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十七条（节选）　监理单位建设期间职责：（一）审查施工单位的安全生产条件；（二）检查施工单位的质量、安全、环保等保证体系的运行情况；
按引导语核对前两项义务
-/
def check_847767d81c15_27 : Rule :=
  ⟨"监理单位建设期间职责", .must, "审查施工单位的安全生产条件", "检查施工单位的质量、安全、环保等保证体系的运行情况"⟩
theorem rule_847767d81c15_27 (e : Evidence) (i : Position) :
    review check_847767d81c15_27 e i = .fulfilled ↔
    e.applies check_847767d81c15_27 i (words check_847767d81c15_27 i) = .yes ∧
    e.fact check_847767d81c15_27 i (words check_847767d81c15_27 i) = .yes :=
  positive_iff check_847767d81c15_27 e i
example : tests check_847767d81c15_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十一条（节选）　实施产品质量监督的依据是：（一）国家和省有关质量的法律、法规及规章；（二）国家标准或行业标准、地方标准、按国家规定制定的企业标准；
按引导语核对前两项的归属
-/
def check_aa7ebbb6ff91_11 : Rule :=
  ⟨"实施产品质量监督的依据是", .member, "国家和省有关质量的法律、法规及规章", "国家标准或行业标准、地方标准、按国家规定制定的企业标准"⟩
theorem rule_aa7ebbb6ff91_11 (e : Evidence) (i : Position) :
    review check_aa7ebbb6ff91_11 e i = .listed ↔
    e.applies check_aa7ebbb6ff91_11 i (words check_aa7ebbb6ff91_11 i) = .yes ∧
    e.fact check_aa7ebbb6ff91_11 i (words check_aa7ebbb6ff91_11 i) = .yes :=
  positive_iff check_aa7ebbb6ff91_11 e i
example : tests check_aa7ebbb6ff91_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十九条（节选）　违反本条例规定有下列行为之一的，由县级以上气象主管机构责令改正，予以警告；造成损失的，依法承担赔偿责任：（一）人工影响天气作业站和作业点未经省气象主管机构会同空中交通管理部门确定，或者擅自变更作业站和作业点未重新申报确定的；（二）作业单位未在批准的空域和时限内开展人工影响天气作业的；
按引导语核对前两项的归属
-/
def check_ee558237ce8d_29 : Rule :=
  ⟨"违反本条例规定有下列行为之一的，由县级以上气象主管机构责令改正，予以警告；造成损失的，依法承担赔偿责任", .member, "人工影响天气作业站和作业点未经省气象主管机构会同空中交通管理部门确定，或者擅自变更作业站和作业点未重新申报确定的", "作业单位未在批准的空域和时限内开展人工影响天气作业的"⟩
theorem rule_ee558237ce8d_29 (e : Evidence) (i : Position) :
    review check_ee558237ce8d_29 e i = .listed ↔
    e.applies check_ee558237ce8d_29 i (words check_ee558237ce8d_29 i) = .yes ∧
    e.fact check_ee558237ce8d_29 i (words check_ee558237ce8d_29 i) = .yes :=
  positive_iff check_ee558237ce8d_29 e i
example : tests check_ee558237ce8d_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十八条（节选）　有下列情形之一的,省人大常委会应当责令承办单位限期整改并报告办理结果；情节严重的,建议有关机关和组织依法追究承办单位负责人及有关责任人员的责任:（一）承办单位不重视建议办理工作,无领导分管、无专人负责的；（二）承办单位对建议办理工作敷衍塞责、相互推诿、逾期不办,造成不良影响的；
按引导语核对前两项的归属
-/
def check_50fde4d989b9_48 : Rule :=
  ⟨"有下列情形之一的,省人大常委会应当责令承办单位限期整改并报告办理结果；情节严重的,建议有关机关和组织依法追究承办单位负责人及有关责任人员的责任", .member, "承办单位不重视建议办理工作,无领导分管、无专人负责的", "承办单位对建议办理工作敷衍塞责、相互推诿、逾期不办,造成不良影响的"⟩
theorem rule_50fde4d989b9_48 (e : Evidence) (i : Position) :
    review check_50fde4d989b9_48 e i = .listed ↔
    e.applies check_50fde4d989b9_48 i (words check_50fde4d989b9_48 i) = .yes ∧
    e.fact check_50fde4d989b9_48 i (words check_50fde4d989b9_48 i) = .yes :=
  positive_iff check_50fde4d989b9_48 e i
example : tests check_50fde4d989b9_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十三条（节选）　除法律、法规另有规定外，政府采购和招标投标等公共资源交易活动，不得有下列限制或者排斥潜在供应商或者投标人的行为：（一）设置或者限定潜在供应商或者投标人的所有制形式、组织形式或者股权结构、规模、注册地等超出采购目的的非必要条件；（二）要求潜在供应商或者投标人设立分支机构；
按引导语核对前两项的归属
-/
def check_dfdc5c01499e_13 : Rule :=
  ⟨"除法律、法规另有规定外，政府采购和招标投标等公共资源交易活动，不得有下列限制或者排斥潜在供应商或者投标人的行为", .member, "设置或者限定潜在供应商或者投标人的所有制形式、组织形式或者股权结构、规模、注册地等超出采购目的的非必要条件", "要求潜在供应商或者投标人设立分支机构"⟩
theorem rule_dfdc5c01499e_13 (e : Evidence) (i : Position) :
    review check_dfdc5c01499e_13 e i = .listed ↔
    e.applies check_dfdc5c01499e_13 i (words check_dfdc5c01499e_13 i) = .yes ∧
    e.fact check_dfdc5c01499e_13 i (words check_dfdc5c01499e_13 i) = .yes :=
  positive_iff check_dfdc5c01499e_13 e i
example : tests check_dfdc5c01499e_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第七十七条（节选）　各级人民政府、有关部门及其工作人员有下列损害营商环境情形的，由有权机关责令改正，逾期不改正的，优化营商环境工作主管部门可以向同级人民政府提出处理建议；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予政务处分：（一）违反规定在政府采购和招标投标等公共资源交易活动中限制或者排斥潜在供应商或者投标人；（二）违反一网通办工作要求对企业开办申请未在规定时限内办结；
按引导语核对前两项的归属
-/
def check_dfdc5c01499e_77 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员有下列损害营商环境情形的，由有权机关责令改正，逾期不改正的，优化营商环境工作主管部门可以向同级人民政府提出处理建议；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予政务处分", .member, "违反规定在政府采购和招标投标等公共资源交易活动中限制或者排斥潜在供应商或者投标人", "违反一网通办工作要求对企业开办申请未在规定时限内办结"⟩
theorem rule_dfdc5c01499e_77 (e : Evidence) (i : Position) :
    review check_dfdc5c01499e_77 e i = .listed ↔
    e.applies check_dfdc5c01499e_77 i (words check_dfdc5c01499e_77 i) = .yes ∧
    e.fact check_dfdc5c01499e_77 i (words check_dfdc5c01499e_77 i) = .yes :=
  positive_iff check_dfdc5c01499e_77 e i
example : tests check_dfdc5c01499e_77 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十九条（节选）　公证员在办理公证时，遇有下列情形之一的，应当自行回避；当事人也有权申请公证员回避，回避申请应当在公证书作成前用书面或者口头方式提出：（一）是公证事项的当事人或者当事人的近亲属；（二）与本公证事项有利害关系；
按引导语核对前两项的归属
-/
def check_a9b8c7ab3dbf_19 : Rule :=
  ⟨"公证员在办理公证时，遇有下列情形之一的，应当自行回避；当事人也有权申请公证员回避，回避申请应当在公证书作成前用书面或者口头方式提出", .member, "是公证事项的当事人或者当事人的近亲属", "与本公证事项有利害关系"⟩
theorem rule_a9b8c7ab3dbf_19 (e : Evidence) (i : Position) :
    review check_a9b8c7ab3dbf_19 e i = .listed ↔
    e.applies check_a9b8c7ab3dbf_19 i (words check_a9b8c7ab3dbf_19 i) = .yes ∧
    e.fact check_a9b8c7ab3dbf_19 i (words check_a9b8c7ab3dbf_19 i) = .yes :=
  positive_iff check_a9b8c7ab3dbf_19 e i
example : tests check_a9b8c7ab3dbf_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十条（节选）　经检测认定的违法超限运输车辆，按照以下方式处理：（一）运载可分载货物的，责令当事人采取卸载、分装等改正措施，消除违法状态；（二）运载不可解体物品的，责令当事人停止违法行为，并告知当事人到有关部门申请办理超限运输许可手续；
按引导语核对前两项的归属
-/
def check_fe13ece2359a_40 : Rule :=
  ⟨"经检测认定的违法超限运输车辆，按照以下方式处理", .member, "运载可分载货物的，责令当事人采取卸载、分装等改正措施，消除违法状态", "运载不可解体物品的，责令当事人停止违法行为，并告知当事人到有关部门申请办理超限运输许可手续"⟩
theorem rule_fe13ece2359a_40 (e : Evidence) (i : Position) :
    review check_fe13ece2359a_40 e i = .listed ↔
    e.applies check_fe13ece2359a_40 i (words check_fe13ece2359a_40 i) = .yes ∧
    e.fact check_fe13ece2359a_40 i (words check_fe13ece2359a_40 i) = .yes :=
  positive_iff check_fe13ece2359a_40 e i
example : tests check_fe13ece2359a_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第十五条（节选）　任何单位、个人不得实施下列损害古茶树及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古茶树；（二）挖根、剥损树皮、过度修剪枝干；
按引导语核对前两项禁止事项
-/
def check_6ef9cc845d8f_15 : Rule :=
  ⟨"任何单位、个人不得实施下列损害古茶树及其生长环境的行为", .ban, "买卖、运输、加工非法采伐、移植的古茶树", "挖根、剥损树皮、过度修剪枝干"⟩
theorem rule_6ef9cc845d8f_15 (e : Evidence) (i : Position) :
    review check_6ef9cc845d8f_15 e i = .prohibited ↔
    e.applies check_6ef9cc845d8f_15 i (words check_6ef9cc845d8f_15 i) = .yes ∧
    e.fact check_6ef9cc845d8f_15 i (words check_6ef9cc845d8f_15 i) = .yes :=
  positive_iff check_6ef9cc845d8f_15 e i
example : tests check_6ef9cc845d8f_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二十二条（节选）　选民按照下列规定登记：（一）农村村民、城镇居民，一般在户口所在地的选区登记；（二）机关、团体、企业事业组织的职工，在其工作单位或者选区登记；
按引导语核对前两项的归属
-/
def check_e5d95655f0a8_22 : Rule :=
  ⟨"选民按照下列规定登记", .member, "农村村民、城镇居民，一般在户口所在地的选区登记", "机关、团体、企业事业组织的职工，在其工作单位或者选区登记"⟩
theorem rule_e5d95655f0a8_22 (e : Evidence) (i : Position) :
    review check_e5d95655f0a8_22 e i = .listed ↔
    e.applies check_e5d95655f0a8_22 i (words check_e5d95655f0a8_22 i) = .yes ∧
    e.fact check_e5d95655f0a8_22 i (words check_e5d95655f0a8_22 i) = .yes :=
  positive_iff check_e5d95655f0a8_22 e i
example : tests check_e5d95655f0a8_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十九条（节选）　在噪声敏感建筑物集中区域，禁止在夜间进行产生噪声污染的施工作业，但有下列情形之一的除外：（一）因生产工艺要求或者特殊需要必须连续作业的；（二）抢修、抢险、应急作业的；
按引导语核对前两项的归属
-/
def check_b581e6e7ef0b_39 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，禁止在夜间进行产生噪声污染的施工作业，但有下列情形之一的除外", .member, "因生产工艺要求或者特殊需要必须连续作业的", "抢修、抢险、应急作业的"⟩
theorem rule_b581e6e7ef0b_39 (e : Evidence) (i : Position) :
    review check_b581e6e7ef0b_39 e i = .listed ↔
    e.applies check_b581e6e7ef0b_39 i (words check_b581e6e7ef0b_39 i) = .yes ∧
    e.fact check_b581e6e7ef0b_39 i (words check_b581e6e7ef0b_39 i) = .yes :=
  positive_iff check_b581e6e7ef0b_39 e i
example : tests check_b581e6e7ef0b_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第六十条（节选）　本条例下列用语含义是：（一）噪声敏感建筑物是指住宅、医院、学校、机关、科研单位等需要保持安静的建筑物。（二）噪声敏感建筑物集中区域是指医疗区、文教科研区和以机关或者居民住宅为主的区域。
按引导语核对前两项的归属
-/
def check_b581e6e7ef0b_60 : Rule :=
  ⟨"本条例下列用语含义是", .member, "噪声敏感建筑物是指住宅、医院、学校、机关、科研单位等需要保持安静的建筑物", "噪声敏感建筑物集中区域是指医疗区、文教科研区和以机关或者居民住宅为主的区域"⟩
theorem rule_b581e6e7ef0b_60 (e : Evidence) (i : Position) :
    review check_b581e6e7ef0b_60 e i = .listed ↔
    e.applies check_b581e6e7ef0b_60 i (words check_b581e6e7ef0b_60 i) = .yes ∧
    e.fact check_b581e6e7ef0b_60 i (words check_b581e6e7ef0b_60 i) = .yes :=
  positive_iff check_b581e6e7ef0b_60 e i
example : tests check_b581e6e7ef0b_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二十条（节选）　在正常使用条件下，房地产开发项目有关设施、设备的最低保修期限为：（一）基础设施工程、房屋建筑的地基基础工程和主体结构工程，最低保修期限为设计文件规定的该工程的合理使用年限；（二）保温工程、屋面防水工程、有防水要求的卫生间、房屋和外墙面的防渗漏，最低保修期限为5年；
按引导语核对前两项的归属
-/
def check_ccc6e08697fc_20 : Rule :=
  ⟨"在正常使用条件下，房地产开发项目有关设施、设备的最低保修期限为", .member, "基础设施工程、房屋建筑的地基基础工程和主体结构工程，最低保修期限为设计文件规定的该工程的合理使用年限", "保温工程、屋面防水工程、有防水要求的卫生间、房屋和外墙面的防渗漏，最低保修期限为5年"⟩
theorem rule_ccc6e08697fc_20 (e : Evidence) (i : Position) :
    review check_ccc6e08697fc_20 e i = .listed ↔
    e.applies check_ccc6e08697fc_20 i (words check_ccc6e08697fc_20 i) = .yes ∧
    e.fact check_ccc6e08697fc_20 i (words check_ccc6e08697fc_20 i) = .yes :=
  positive_iff check_ccc6e08697fc_20 e i
example : tests check_ccc6e08697fc_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十八条（节选）　禁止发布、传播下列信息：（一）危害国家主权、安全和发展利益；（二）损害社会公共利益和他人合法权益；
按引导语核对前两项禁止事项
-/
def check_a29264758ec6_28 : Rule :=
  ⟨"禁止发布、传播下列信息", .ban, "危害国家主权、安全和发展利益", "损害社会公共利益和他人合法权益"⟩
theorem rule_a29264758ec6_28 (e : Evidence) (i : Position) :
    review check_a29264758ec6_28 e i = .prohibited ↔
    e.applies check_a29264758ec6_28 i (words check_a29264758ec6_28 i) = .yes ∧
    e.fact check_a29264758ec6_28 i (words check_a29264758ec6_28 i) = .yes :=
  positive_iff check_a29264758ec6_28 e i
example : tests check_a29264758ec6_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十一条（节选）　因下列情形之一造成的学生人身伤害事故，学校应当依法承担相应的责任：（一）学校的校舍、场地和其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施、设备不符合国家、行业和省的安全和卫生标准，或者有明显不安全因素的；（二）学校的安全保卫、消防和设施设备管理等安全管理制度有明显疏漏，或者管理混乱，存在安全隐患，未及时采取措施的；
按引导语核对前两项的归属
-/
def check_df810be7c986_31 : Rule :=
  ⟨"因下列情形之一造成的学生人身伤害事故，学校应当依法承担相应的责任", .member, "学校的校舍、场地和其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施、设备不符合国家、行业和省的安全和卫生标准，或者有明显不安全因素的", "学校的安全保卫、消防和设施设备管理等安全管理制度有明显疏漏，或者管理混乱，存在安全隐患，未及时采取措施的"⟩
theorem rule_df810be7c986_31 (e : Evidence) (i : Position) :
    review check_df810be7c986_31 e i = .listed ↔
    e.applies check_df810be7c986_31 i (words check_df810be7c986_31 i) = .yes ∧
    e.fact check_df810be7c986_31 i (words check_df810be7c986_31 i) = .yes :=
  positive_iff check_df810be7c986_31 e i
example : tests check_df810be7c986_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十二条（节选）　因下列情形之一造成的学生人身伤害事故，学校已经履行了相应职责，行为并无不当的，学校无法律责任：（一）地震、雷击、洪水、泥石流等不可抗力自然因素造成的；（二）来自学校外部的突发性、偶发性侵害造成的；
按引导语核对前两项的归属
-/
def check_df810be7c986_32 : Rule :=
  ⟨"因下列情形之一造成的学生人身伤害事故，学校已经履行了相应职责，行为并无不当的，学校无法律责任", .member, "地震、雷击、洪水、泥石流等不可抗力自然因素造成的", "来自学校外部的突发性、偶发性侵害造成的"⟩
theorem rule_df810be7c986_32 (e : Evidence) (i : Position) :
    review check_df810be7c986_32 e i = .listed ↔
    e.applies check_df810be7c986_32 i (words check_df810be7c986_32 i) = .yes ∧
    e.fact check_df810be7c986_32 i (words check_df810be7c986_32 i) = .yes :=
  positive_iff check_df810be7c986_32 e i
example : tests check_df810be7c986_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十三条（节选）　下列情形造成学生人身伤害后果的事故，学校已经尽到管理职责，行为并无不当的，不承担事故责任；事故责任应当按照有关法律法规或者其他有关规定认定：（一）学生自行上学、放学、返校、离校途中或者期间发生的；（二）放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的；
按引导语核对前两项的归属
-/
def check_df810be7c986_33 : Rule :=
  ⟨"下列情形造成学生人身伤害后果的事故，学校已经尽到管理职责，行为并无不当的，不承担事故责任；事故责任应当按照有关法律法规或者其他有关规定认定", .member, "学生自行上学、放学、返校、离校途中或者期间发生的", "放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的"⟩
theorem rule_df810be7c986_33 (e : Evidence) (i : Position) :
    review check_df810be7c986_33 e i = .listed ↔
    e.applies check_df810be7c986_33 i (words check_df810be7c986_33 i) = .yes ∧
    e.fact check_df810be7c986_33 i (words check_df810be7c986_33 i) = .yes :=
  positive_iff check_df810be7c986_33 e i
example : tests check_df810be7c986_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十四条（节选）　生产经营单位应当具备下列安全生产条件：（一）生产经营场所及设备、设施符合有关安全生产法律、法规的规定，符合国家标准、行业标准或者地方标准的要求；（二）依法设置安全生产管理机构或者配备专职、兼职安全生产管理人员，专职、兼职安全生产管理人员的数量应当满足安全生产工作的需要；
按引导语核对前两项义务
-/
def check_440172a91365_14 : Rule :=
  ⟨"生产经营单位应当具备下列安全生产条件", .must, "生产经营场所及设备、设施符合有关安全生产法律、法规的规定，符合国家标准、行业标准或者地方标准的要求", "依法设置安全生产管理机构或者配备专职、兼职安全生产管理人员，专职、兼职安全生产管理人员的数量应当满足安全生产工作的需要"⟩
theorem rule_440172a91365_14 (e : Evidence) (i : Position) :
    review check_440172a91365_14 e i = .fulfilled ↔
    e.applies check_440172a91365_14 i (words check_440172a91365_14 i) = .yes ∧
    e.fact check_440172a91365_14 i (words check_440172a91365_14 i) = .yes :=
  positive_iff check_440172a91365_14 e i
example : tests check_440172a91365_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第四条（节选）　安顺屯堡文化遗产保护内容主要为：(一)具有安顺屯堡传统风貌、历史文化特色的村寨、街区及民居、寺庙、戏楼、手工作坊等建(构)筑物；(二)具有历史、科学、艺术价值的古迹和遗址；
按引导语核对前两项的归属
-/
def check_f0a9db752601_4 : Rule :=
  ⟨"安顺屯堡文化遗产保护内容主要为", .member, "具有安顺屯堡传统风貌、历史文化特色的村寨、街区及民居、寺庙、戏楼、手工作坊等建(构)筑物", "具有历史、科学、艺术价值的古迹和遗址"⟩
theorem rule_f0a9db752601_4 (e : Evidence) (i : Position) :
    review check_f0a9db752601_4 e i = .listed ↔
    e.applies check_f0a9db752601_4 i (words check_f0a9db752601_4 i) = .yes ∧
    e.fact check_f0a9db752601_4 i (words check_f0a9db752601_4 i) = .yes :=
  positive_iff check_f0a9db752601_4 e i
example : tests check_f0a9db752601_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第八条（节选）　工伤预防费支出范围：（一）工伤预防的宣传、培训；（二）工伤预防的调查、统计和分析；
按引导语核对前两项的归属
-/
def check_7494040a8b7c_8 : Rule :=
  ⟨"工伤预防费支出范围", .member, "工伤预防的宣传、培训", "工伤预防的调查、统计和分析"⟩
theorem rule_7494040a8b7c_8 (e : Evidence) (i : Position) :
    review check_7494040a8b7c_8 e i = .listed ↔
    e.applies check_7494040a8b7c_8 i (words check_7494040a8b7c_8 i) = .yes ∧
    e.fact check_7494040a8b7c_8 i (words check_7494040a8b7c_8 i) = .yes :=
  positive_iff check_7494040a8b7c_8 e i
example : tests check_7494040a8b7c_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十七条（节选）　广播电视台（站）禁止播放有下列内容的节目：（一）危害国家统一、主权和领土完整的；（二）危害社会稳定和民族团结的；
按引导语核对前两项禁止事项
-/
def check_375899f30040_27 : Rule :=
  ⟨"广播电视台（站）禁止播放有下列内容的节目", .ban, "危害国家统一、主权和领土完整的", "危害社会稳定和民族团结的"⟩
theorem rule_375899f30040_27 (e : Evidence) (i : Position) :
    review check_375899f30040_27 e i = .prohibited ↔
    e.applies check_375899f30040_27 i (words check_375899f30040_27 i) = .yes ∧
    e.fact check_375899f30040_27 i (words check_375899f30040_27 i) = .yes :=
  positive_iff check_375899f30040_27 e i
example : tests check_375899f30040_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第三十五条（节选）　违反第二十九条规定的，广播电视行政管理部门分别作如下处理：（一）未持有许可证制作电视剧的，责令其停止制作，没收其素材和完成的母带，并处以该电视剧总投资的10％至15％的罚款；（二）对涂改、出卖、租借、转让许可证的，除暂扣或者吊销许可证外，并处以５万元以下罚款，没收电视剧的素材和母带；
按引导语核对前两项的归属
-/
def check_375899f30040_35 : Rule :=
  ⟨"违反第二十九条规定的，广播电视行政管理部门分别作如下处理", .member, "未持有许可证制作电视剧的，责令其停止制作，没收其素材和完成的母带，并处以该电视剧总投资的10％至15％的罚款", "对涂改、出卖、租借、转让许可证的，除暂扣或者吊销许可证外，并处以５万元以下罚款，没收电视剧的素材和母带"⟩
theorem rule_375899f30040_35 (e : Evidence) (i : Position) :
    review check_375899f30040_35 e i = .listed ↔
    e.applies check_375899f30040_35 i (words check_375899f30040_35 i) = .yes ∧
    e.fact check_375899f30040_35 i (words check_375899f30040_35 i) = .yes :=
  positive_iff check_375899f30040_35 e i
example : tests check_375899f30040_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第八条（节选）　县级以上人民政府及其有关部门和单位采取下列措施，引导、支持慈善事业发展：（一）依法落实对慈善组织、捐赠人、受益人的税费优惠政策，为慈善组织、捐赠人等办理涉税事项提供服务便利；（二）依法通过购买服务等方式，支持符合条件的慈善组织向社会提供服务；
按引导语核对前两项的归属
-/
def check_d6c709412b76_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门和单位采取下列措施，引导、支持慈善事业发展", .member, "依法落实对慈善组织、捐赠人、受益人的税费优惠政策，为慈善组织、捐赠人等办理涉税事项提供服务便利", "依法通过购买服务等方式，支持符合条件的慈善组织向社会提供服务"⟩
theorem rule_d6c709412b76_8 (e : Evidence) (i : Position) :
    review check_d6c709412b76_8 e i = .listed ↔
    e.applies check_d6c709412b76_8 i (words check_d6c709412b76_8 i) = .yes ∧
    e.fact check_d6c709412b76_8 i (words check_d6c709412b76_8 i) = .yes :=
  positive_iff check_d6c709412b76_8 e i
example : tests check_d6c709412b76_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第三十四条（节选）　有下列情形之一的，由上级机关责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分；违反治安管理处罚有关规定规定的，由公安机关予以处罚：（一）强制教师从事非教育教学活动的；（二）克扣、挪用教师工资和政策性补贴的；
按引导语核对前两项的归属
-/
def check_94309a0da2f0_34 : Rule :=
  ⟨"有下列情形之一的，由上级机关责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分；违反治安管理处罚有关规定规定的，由公安机关予以处罚", .member, "强制教师从事非教育教学活动的", "克扣、挪用教师工资和政策性补贴的"⟩
theorem rule_94309a0da2f0_34 (e : Evidence) (i : Position) :
    review check_94309a0da2f0_34 e i = .listed ↔
    e.applies check_94309a0da2f0_34 i (words check_94309a0da2f0_34 i) = .yes ∧
    e.fact check_94309a0da2f0_34 i (words check_94309a0da2f0_34 i) = .yes :=
  positive_iff check_94309a0da2f0_34 e i
example : tests check_94309a0da2f0_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十二条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在公共场所着装整洁得体，言行举止文明，不大声喧哗；（二）等候服务依次排队；
按引导语核对前两项义务
-/
def check_0b7bbd2bd614_12 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .must, "在公共场所着装整洁得体，言行举止文明，不大声喧哗", "等候服务依次排队"⟩
theorem rule_0b7bbd2bd614_12 (e : Evidence) (i : Position) :
    review check_0b7bbd2bd614_12 e i = .fulfilled ↔
    e.applies check_0b7bbd2bd614_12 i (words check_0b7bbd2bd614_12 i) = .yes ∧
    e.fact check_0b7bbd2bd614_12 i (words check_0b7bbd2bd614_12 i) = .yes :=
  positive_iff check_0b7bbd2bd614_12 e i
example : tests check_0b7bbd2bd614_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十三条（节选）　公民应当增强公共卫生安全意识，爱护公共环境卫生，自觉遵守下列规定：（一）爱护市容，不随地吐痰、便溺；（二）按照规定分类投放垃圾，不乱扔垃圾、杂物；
按引导语核对前两项义务
-/
def check_0b7bbd2bd614_13 : Rule :=
  ⟨"公民应当增强公共卫生安全意识，爱护公共环境卫生，自觉遵守下列规定", .must, "爱护市容，不随地吐痰、便溺", "按照规定分类投放垃圾，不乱扔垃圾、杂物"⟩
theorem rule_0b7bbd2bd614_13 (e : Evidence) (i : Position) :
    review check_0b7bbd2bd614_13 e i = .fulfilled ↔
    e.applies check_0b7bbd2bd614_13 i (words check_0b7bbd2bd614_13 i) = .yes ∧
    e.fact check_0b7bbd2bd614_13 i (words check_0b7bbd2bd614_13 i) = .yes :=
  positive_iff check_0b7bbd2bd614_13 e i
example : tests check_0b7bbd2bd614_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十二条（节选）　旅游者在旅游活动中应当遵守社会公共秩序和社会公德，履行下列义务：（一）遵守旅游安全规定；（二）爱护旅游环境、旅游设施；
按引导语核对前两项义务
-/
def check_c368abf7ef45_52 : Rule :=
  ⟨"旅游者在旅游活动中应当遵守社会公共秩序和社会公德，履行下列义务", .must, "遵守旅游安全规定", "爱护旅游环境、旅游设施"⟩
theorem rule_c368abf7ef45_52 (e : Evidence) (i : Position) :
    review check_c368abf7ef45_52 e i = .fulfilled ↔
    e.applies check_c368abf7ef45_52 i (words check_c368abf7ef45_52 i) = .yes ∧
    e.fact check_c368abf7ef45_52 i (words check_c368abf7ef45_52 i) = .yes :=
  positive_iff check_c368abf7ef45_52 e i
example : tests check_c368abf7ef45_52 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第四十九条（节选）　本条例下列用语的含义：（一）辐射无线电波的非无线电设备，是指辐射无线电波的工业设备、科研设备、医疗设备、电气化运输系统、高压电力线及其他电器装置。（二）无线电管理技术设施，是指利用技术手段执行无线电管理任务的各类设施（含附属设施），包括无线电监测台（站）、无线电检测设备和无线电管理信息化设备等。
按引导语核对前两项的归属
-/
def check_930d5c4b7697_49 : Rule :=
  ⟨"本条例下列用语的含义", .member, "辐射无线电波的非无线电设备，是指辐射无线电波的工业设备、科研设备、医疗设备、电气化运输系统、高压电力线及其他电器装置", "无线电管理技术设施，是指利用技术手段执行无线电管理任务的各类设施（含附属设施），包括无线电监测台（站）、无线电检测设备和无线电管理信息化设备等"⟩
theorem rule_930d5c4b7697_49 (e : Evidence) (i : Position) :
    review check_930d5c4b7697_49 e i = .listed ↔
    e.applies check_930d5c4b7697_49 i (words check_930d5c4b7697_49 i) = .yes ∧
    e.fact check_930d5c4b7697_49 i (words check_930d5c4b7697_49 i) = .yes :=
  positive_iff check_930d5c4b7697_49 e i
example : tests check_930d5c4b7697_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十七条（节选）　本条例中下列用语的含义：（一）密切接触未成年人的单位，是指学校、幼儿园等教育机构；校外培训机构；未成年人救助保护机构、儿童福利机构等未成年人安置、救助机构；婴幼儿照护服务机构、早期教育服务机构；校外托管、临时看护机构；家政服务机构；为未成年人提供医疗服务的医疗机构；其他对未成年人负有教育、培训、监护、救助、看护、医疗等职责的企业事业单位、社会组织等。（二）学校，是指普通中小学、特殊教育学校、中等职业学校、专门学校。
按引导语核对前两项的归属
-/
def check_89d8fa268aac_87 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "密切接触未成年人的单位，是指学校、幼儿园等教育机构；校外培训机构；未成年人救助保护机构、儿童福利机构等未成年人安置、救助机构；婴幼儿照护服务机构、早期教育服务机构；校外托管、临时看护机构；家政服务机构；为未成年人提供医疗服务的医疗机构；其他对未成年人负有教育、培训、监护、救助、看护、医疗等职责的企业事业单位、社会组织等", "学校，是指普通中小学、特殊教育学校、中等职业学校、专门学校"⟩
theorem rule_89d8fa268aac_87 (e : Evidence) (i : Position) :
    review check_89d8fa268aac_87 e i = .listed ↔
    e.applies check_89d8fa268aac_87 i (words check_89d8fa268aac_87 i) = .yes ∧
    e.fact check_89d8fa268aac_87 i (words check_89d8fa268aac_87 i) = .yes :=
  positive_iff check_89d8fa268aac_87 e i
example : tests check_89d8fa268aac_87 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十三条（节选）　水利工程保护范围划定标准：（一）水库、水电站及堤防工程按照水库、水电站大坝安全管理及堤防工程的有关规定划定；（二）大中型闸坝为上、下游各一百米至二百米；两端各五十米至一百米；
按引导语核对前两项的归属
-/
def check_7a1225cc6167_13 : Rule :=
  ⟨"水利工程保护范围划定标准", .member, "水库、水电站及堤防工程按照水库、水电站大坝安全管理及堤防工程的有关规定划定", "大中型闸坝为上、下游各一百米至二百米；两端各五十米至一百米"⟩
theorem rule_7a1225cc6167_13 (e : Evidence) (i : Position) :
    review check_7a1225cc6167_13 e i = .listed ↔
    e.applies check_7a1225cc6167_13 i (words check_7a1225cc6167_13 i) = .yes ∧
    e.fact check_7a1225cc6167_13 i (words check_7a1225cc6167_13 i) = .yes :=
  positive_iff check_7a1225cc6167_13 e i
example : tests check_7a1225cc6167_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十五条（节选）　水利工程管理范围划定标准：（一）水库、水电站及堤防工程按照水库、水电站大坝安全及堤防工程的有关规定划定；（二）大中型闸坝为上、下游五十米至一百五十米，两端各三十米至七十米；
按引导语核对前两项的归属
-/
def check_7a1225cc6167_15 : Rule :=
  ⟨"水利工程管理范围划定标准", .member, "水库、水电站及堤防工程按照水库、水电站大坝安全及堤防工程的有关规定划定", "大中型闸坝为上、下游五十米至一百五十米，两端各三十米至七十米"⟩
theorem rule_7a1225cc6167_15 (e : Evidence) (i : Position) :
    review check_7a1225cc6167_15 e i = .listed ↔
    e.applies check_7a1225cc6167_15 i (words check_7a1225cc6167_15 i) = .yes ∧
    e.fact check_7a1225cc6167_15 i (words check_7a1225cc6167_15 i) = .yes :=
  positive_iff check_7a1225cc6167_15 e i
example : tests check_7a1225cc6167_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十五条（节选）　县级以上人民政府有关主管部门按照下列规定履行水污染防治监督管理职责：（一）水行政主管部门会同其他部门编制与调整水资源保护规划和水功能区划，提出水体限制排污总量意见，负责饮用水水源地建设和农村饮用水水源安全，依法开展水功能区水质监测；（二）农业主管部门负责防止和减少农业生产资料形成的污染，指导畜禽、水产养殖和渔业船舶的水污染防治，推进农业废弃物的减量化、资源化和无害化；
按引导语核对前两项义务
-/
def check_065fd24002b8_15 : Rule :=
  ⟨"县级以上人民政府有关主管部门按照下列规定履行水污染防治监督管理职责", .must, "水行政主管部门会同其他部门编制与调整水资源保护规划和水功能区划，提出水体限制排污总量意见，负责饮用水水源地建设和农村饮用水水源安全，依法开展水功能区水质监测", "农业主管部门负责防止和减少农业生产资料形成的污染，指导畜禽、水产养殖和渔业船舶的水污染防治，推进农业废弃物的减量化、资源化和无害化"⟩
theorem rule_065fd24002b8_15 (e : Evidence) (i : Position) :
    review check_065fd24002b8_15 e i = .fulfilled ↔
    e.applies check_065fd24002b8_15 i (words check_065fd24002b8_15 i) = .yes ∧
    e.fact check_065fd24002b8_15 i (words check_065fd24002b8_15 i) = .yes :=
  positive_iff check_065fd24002b8_15 e i
example : tests check_065fd24002b8_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十三条（节选）　建设与航道有关的工程，建设单位应当在工程可行性研究阶段开展航道通航条件影响评价，并报送有审核权的交通运输主管部门审核，但下列工程除外：（一）临河、临湖的中小河流治理工程；（二）不通航河流上建设的水工程；
按引导语核对前两项的归属
-/
def check_0b4121f8d584_13 : Rule :=
  ⟨"建设与航道有关的工程，建设单位应当在工程可行性研究阶段开展航道通航条件影响评价，并报送有审核权的交通运输主管部门审核，但下列工程除外", .member, "临河、临湖的中小河流治理工程", "不通航河流上建设的水工程"⟩
theorem rule_0b4121f8d584_13 (e : Evidence) (i : Position) :
    review check_0b4121f8d584_13 e i = .listed ↔
    e.applies check_0b4121f8d584_13 i (words check_0b4121f8d584_13 i) = .yes ∧
    e.fact check_0b4121f8d584_13 i (words check_0b4121f8d584_13 i) = .yes :=
  positive_iff check_0b4121f8d584_13 e i
example : tests check_0b4121f8d584_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第二十二条（节选）　河道管理范围的划定：（一）有堤防或者护岸的，以堤防外坡脚线、护岸控导工程外沿线确定，包括两岸堤防或者护岸之间的水域、整治工程、沙洲、滩地（含可耕地）、行洪区等；（二）无堤防的，有防洪规划的按照设计洪水位确定；无防洪规划的按照国家防洪标准规定确定；
按引导语核对前两项的归属
-/
def check_e26f067e61cc_22 : Rule :=
  ⟨"河道管理范围的划定", .member, "有堤防或者护岸的，以堤防外坡脚线、护岸控导工程外沿线确定，包括两岸堤防或者护岸之间的水域、整治工程、沙洲、滩地（含可耕地）、行洪区等", "无堤防的，有防洪规划的按照设计洪水位确定；无防洪规划的按照国家防洪标准规定确定"⟩
theorem rule_e26f067e61cc_22 (e : Evidence) (i : Position) :
    review check_e26f067e61cc_22 e i = .listed ↔
    e.applies check_e26f067e61cc_22 i (words check_e26f067e61cc_22 i) = .yes ∧
    e.fact check_e26f067e61cc_22 i (words check_e26f067e61cc_22 i) = .yes :=
  positive_iff check_e26f067e61cc_22 e i
example : tests check_e26f067e61cc_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第八条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；
按引导语核对前两项的归属
-/
def check_be512f61fbd4_8 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助", .member, "依法请求国家赔偿", "请求给予社会保险待遇或者社会救助"⟩
theorem rule_be512f61fbd4_8 (e : Evidence) (i : Position) :
    review check_be512f61fbd4_8 e i = .listed ↔
    e.applies check_be512f61fbd4_8 i (words check_be512f61fbd4_8 i) = .yes ∧
    e.fact check_be512f61fbd4_8 i (words check_be512f61fbd4_8 i) = .yes :=
  positive_iff check_be512f61fbd4_8 e i
example : tests check_be512f61fbd4_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十一条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）最低生活保障家庭成员、特困人员、孤儿、事实无人抚养儿童等社会救助对象；
按引导语核对前两项的归属
-/
def check_be512f61fbd4_11 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "最低生活保障家庭成员、特困人员、孤儿、事实无人抚养儿童等社会救助对象"⟩
theorem rule_be512f61fbd4_11 (e : Evidence) (i : Position) :
    review check_be512f61fbd4_11 e i = .listed ↔
    e.applies check_be512f61fbd4_11 i (words check_be512f61fbd4_11 i) = .yes ∧
    e.fact check_be512f61fbd4_11 i (words check_be512f61fbd4_11 i) = .yes :=
  positive_iff check_be512f61fbd4_11 e i
example : tests check_be512f61fbd4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第五条（节选）　法治宣传教育的基本任务是：（一）宣传贯彻习近平法治思想，增强法治宣传的政治自觉、思想自觉和行动自觉；（二）宣传以宪法为核心的中国特色社会主义法律体系基本内容，普及宪法、法律、法规基本知识；
按引导语核对前两项的归属
-/
def check_5b26eb0e5cc7_5 : Rule :=
  ⟨"法治宣传教育的基本任务是", .member, "宣传贯彻习近平法治思想，增强法治宣传的政治自觉、思想自觉和行动自觉", "宣传以宪法为核心的中国特色社会主义法律体系基本内容，普及宪法、法律、法规基本知识"⟩
theorem rule_5b26eb0e5cc7_5 (e : Evidence) (i : Position) :
    review check_5b26eb0e5cc7_5 e i = .listed ↔
    e.applies check_5b26eb0e5cc7_5 i (words check_5b26eb0e5cc7_5 i) = .yes ∧
    e.fact check_5b26eb0e5cc7_5 i (words check_5b26eb0e5cc7_5 i) = .yes :=
  positive_iff check_5b26eb0e5cc7_5 e i
example : tests check_5b26eb0e5cc7_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十五条（节选）　经营者向消费者提供商品或者服务采用格式条款订立合同，或者使用预先拟定对合同双方权利义务作出规定的通知、声明、店堂告示等的，应当以单独告知、字体加粗、弹窗等显著方式提醒消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明，不得作出含有下列内容的规定：（一）免除或者部分免除经营者对其所提供的商品或者服务应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用、赔偿损失等责任；（二）排除或者限制消费者提出修理、重作、更换、退货、赔偿损失以及获得违约金和其他合理赔偿的权利；
按引导语核对前两项的归属
-/
def check_e89378e5bdcf_15 : Rule :=
  ⟨"经营者向消费者提供商品或者服务采用格式条款订立合同，或者使用预先拟定对合同双方权利义务作出规定的通知、声明、店堂告示等的，应当以单独告知、字体加粗、弹窗等显著方式提醒消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明，不得作出含有下列内容的规定", .member, "免除或者部分免除经营者对其所提供的商品或者服务应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用、赔偿损失等责任", "排除或者限制消费者提出修理、重作、更换、退货、赔偿损失以及获得违约金和其他合理赔偿的权利"⟩
theorem rule_e89378e5bdcf_15 (e : Evidence) (i : Position) :
    review check_e89378e5bdcf_15 e i = .listed ↔
    e.applies check_e89378e5bdcf_15 i (words check_e89378e5bdcf_15 i) = .yes ∧
    e.fact check_e89378e5bdcf_15 i (words check_e89378e5bdcf_15 i) = .yes :=
  positive_iff check_e89378e5bdcf_15 e i
example : tests check_e89378e5bdcf_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十七条（节选）　禁止下列影响消防安全的行为：（一）在防火卷帘下堆放物品；（二）破坏建筑物的防火、防烟分区；
按引导语核对前两项禁止事项
-/
def check_662daf1c56b6_37 : Rule :=
  ⟨"禁止下列影响消防安全的行为", .ban, "在防火卷帘下堆放物品", "破坏建筑物的防火、防烟分区"⟩
theorem rule_662daf1c56b6_37 (e : Evidence) (i : Position) :
    review check_662daf1c56b6_37 e i = .prohibited ↔
    e.applies check_662daf1c56b6_37 i (words check_662daf1c56b6_37 i) = .yes ∧
    e.fact check_662daf1c56b6_37 i (words check_662daf1c56b6_37 i) = .yes :=
  positive_iff check_662daf1c56b6_37 e i
example : tests check_662daf1c56b6_37 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第七条（节选）　县级以上人民政府的爱卫会的主要职责是：（一）宣传、组织实施爱国卫生法律、法规、规章和政策；（二）统一规划、部署、协调本行政区域内的爱国卫生工作；
按引导语核对前两项义务
-/
def check_75633743746a_7 : Rule :=
  ⟨"县级以上人民政府的爱卫会的主要职责是", .must, "宣传、组织实施爱国卫生法律、法规、规章和政策", "统一规划、部署、协调本行政区域内的爱国卫生工作"⟩
theorem rule_75633743746a_7 (e : Evidence) (i : Position) :
    review check_75633743746a_7 e i = .fulfilled ↔
    e.applies check_75633743746a_7 i (words check_75633743746a_7 i) = .yes ∧
    e.fact check_75633743746a_7 i (words check_75633743746a_7 i) = .yes :=
  positive_iff check_75633743746a_7 e i
example : tests check_75633743746a_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十三条（节选）　有以下情形之一的，按照下列规定给予处罚：（一）违反本条例第九条规定的，责令消除危害，并处以500元以上3000元以下罚款；（二）违反本条例第十条第一款规定的，责令改正，并处以5元以上500元以下罚款；
按引导语核对前两项的归属
-/
def check_75633743746a_23 : Rule :=
  ⟨"有以下情形之一的，按照下列规定给予处罚", .member, "违反本条例第九条规定的，责令消除危害，并处以500元以上3000元以下罚款", "违反本条例第十条第一款规定的，责令改正，并处以5元以上500元以下罚款"⟩
theorem rule_75633743746a_23 (e : Evidence) (i : Position) :
    review check_75633743746a_23 e i = .listed ↔
    e.applies check_75633743746a_23 i (words check_75633743746a_23 i) = .yes ∧
    e.fact check_75633743746a_23 i (words check_75633743746a_23 i) = .yes :=
  positive_iff check_75633743746a_23 e i
example : tests check_75633743746a_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十四条（节选）　符合下列条件之一的，由县级以上人民政府和红十字会给予表彰和奖励：（一）公民无偿献血累计1000毫升以上的；（二）家庭无偿献血2000毫升以上的；
按引导语核对前两项的归属
-/
def check_fc22918bcd9f_24 : Rule :=
  ⟨"符合下列条件之一的，由县级以上人民政府和红十字会给予表彰和奖励", .member, "公民无偿献血累计1000毫升以上的", "家庭无偿献血2000毫升以上的"⟩
theorem rule_fc22918bcd9f_24 (e : Evidence) (i : Position) :
    review check_fc22918bcd9f_24 e i = .listed ↔
    e.applies check_fc22918bcd9f_24 i (words check_fc22918bcd9f_24 i) = .yes ∧
    e.fact check_fc22918bcd9f_24 i (words check_fc22918bcd9f_24 i) = .yes :=
  positive_iff check_fc22918bcd9f_24 e i
example : tests check_fc22918bcd9f_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第六十三条（节选）　企业事业单位和其他生产经营者有下列违法排污行为之一，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：（一）超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的；（二）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的；
按引导语核对前两项的归属
-/
def check_99ecb89ee271_63 : Rule :=
  ⟨"企业事业单位和其他生产经营者有下列违法排污行为之一，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .member, "超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的"⟩
theorem rule_99ecb89ee271_63 (e : Evidence) (i : Position) :
    review check_99ecb89ee271_63 e i = .listed ↔
    e.applies check_99ecb89ee271_63 i (words check_99ecb89ee271_63 i) = .yes ∧
    e.fact check_99ecb89ee271_63 i (words check_99ecb89ee271_63 i) = .yes :=
  positive_iff check_99ecb89ee271_63 e i
example : tests check_99ecb89ee271_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第十五条（节选）　电梯制造单位应当保证所制造电梯的配件供应，对其制造的电梯安全运行情况进行跟踪调查和了解，并为电梯的维护保养单位或者使用单位提供以下技术指导和服务：（一）指导制定电梯事故应急专项预案；（二）提供应急的电梯零部件及相应技术支持；
按引导语核对前两项的归属
-/
def check_66b9ba44518c_15 : Rule :=
  ⟨"电梯制造单位应当保证所制造电梯的配件供应，对其制造的电梯安全运行情况进行跟踪调查和了解，并为电梯的维护保养单位或者使用单位提供以下技术指导和服务", .member, "指导制定电梯事故应急专项预案", "提供应急的电梯零部件及相应技术支持"⟩
theorem rule_66b9ba44518c_15 (e : Evidence) (i : Position) :
    review check_66b9ba44518c_15 e i = .listed ↔
    e.applies check_66b9ba44518c_15 i (words check_66b9ba44518c_15 i) = .yes ∧
    e.fact check_66b9ba44518c_15 i (words check_66b9ba44518c_15 i) = .yes :=
  positive_iff check_66b9ba44518c_15 e i
example : tests check_66b9ba44518c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十条（节选）　信用主体有下列严重失信行为之一的，应当按照国家规定列入严重失信主体名单：（一）严重危害人民群众身体健康和生命财产安全的行为；（二）严重破坏市场公平竞争秩序和社会正常秩序的行为；
按引导语核对前两项的归属
-/
def check_12718b360098_30 : Rule :=
  ⟨"信用主体有下列严重失信行为之一的，应当按照国家规定列入严重失信主体名单", .member, "严重危害人民群众身体健康和生命财产安全的行为", "严重破坏市场公平竞争秩序和社会正常秩序的行为"⟩
theorem rule_12718b360098_30 (e : Evidence) (i : Position) :
    review check_12718b360098_30 e i = .listed ↔
    e.applies check_12718b360098_30 i (words check_12718b360098_30 i) = .yes ∧
    e.fact check_12718b360098_30 i (words check_12718b360098_30 i) = .yes :=
  positive_iff check_12718b360098_30 e i
example : tests check_12718b360098_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十二条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织应当在向发展改革部门报送失信信息前，书面告知失信主体，提示其限期对自身信用状况进行修复；逾期未修复或者在此期限内实施新的失信行为的，国家机关、法律法规授权的具有管理公共事务职能的组织应当依照失信惩戒措施清单，采取下列惩戒措施：（一）在实施行政许可等工作中，列为重点审查对象，不适用简化程序；（二）在实施财政资金资助等政策扶持中，作相应限制；
按引导语核对前两项的归属
-/
def check_12718b360098_32 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织应当在向发展改革部门报送失信信息前，书面告知失信主体，提示其限期对自身信用状况进行修复；逾期未修复或者在此期限内实施新的失信行为的，国家机关、法律法规授权的具有管理公共事务职能的组织应当依照失信惩戒措施清单，采取下列惩戒措施", .member, "在实施行政许可等工作中，列为重点审查对象，不适用简化程序", "在实施财政资金资助等政策扶持中，作相应限制"⟩
theorem rule_12718b360098_32 (e : Evidence) (i : Position) :
    review check_12718b360098_32 e i = .listed ↔
    e.applies check_12718b360098_32 i (words check_12718b360098_32 i) = .yes ∧
    e.fact check_12718b360098_32 i (words check_12718b360098_32 i) = .yes :=
  positive_iff check_12718b360098_32 e i
example : tests check_12718b360098_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十条（节选）　社会科学普及的内容包括：（一）马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想；（二）中国共产党人的精神谱系；
按引导语核对前两项的归属
-/
def check_fe6b11dfd193_10 : Rule :=
  ⟨"社会科学普及的内容包括", .member, "马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "中国共产党人的精神谱系"⟩
theorem rule_fe6b11dfd193_10 (e : Evidence) (i : Position) :
    review check_fe6b11dfd193_10 e i = .listed ↔
    e.applies check_fe6b11dfd193_10 i (words check_fe6b11dfd193_10 i) = .yes ∧
    e.fact check_fe6b11dfd193_10 i (words check_fe6b11dfd193_10 i) = .yes :=
  positive_iff check_fe6b11dfd193_10 e i
example : tests check_fe6b11dfd193_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十五条（节选）　科协应当发挥科学技术普及工作主要社会力量的作用，为提高全民科学素质提供下列服务：（一）协助政府制定全民科学素质行动规划，为科学技术普及工作、持续提高全省公民科学素质提供建议；（二）组织开展群众性、社会性、经常性的科学技术普及活动，支持和指导有关社会组织和企业、事业单位开展科学技术普及活动；
按引导语核对前两项义务
-/
def check_bd5939e331e1_15 : Rule :=
  ⟨"科协应当发挥科学技术普及工作主要社会力量的作用，为提高全民科学素质提供下列服务", .must, "协助政府制定全民科学素质行动规划，为科学技术普及工作、持续提高全省公民科学素质提供建议", "组织开展群众性、社会性、经常性的科学技术普及活动，支持和指导有关社会组织和企业、事业单位开展科学技术普及活动"⟩
theorem rule_bd5939e331e1_15 (e : Evidence) (i : Position) :
    review check_bd5939e331e1_15 e i = .fulfilled ↔
    e.applies check_bd5939e331e1_15 i (words check_bd5939e331e1_15 i) = .yes ∧
    e.fact check_bd5939e331e1_15 i (words check_bd5939e331e1_15 i) = .yes :=
  positive_iff check_bd5939e331e1_15 e i
example : tests check_bd5939e331e1_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第七条（节选）　科技投入资金的主要来源：（一）各级财政预算安排的科技三项费、科学事业费和用于科学技术的其他经费，基建预算安排的科研基建费；（二）企业事业单位投入的科技资金和国家政策扶持留给企业事业单位用于发展科技的资金；
按引导语核对前两项的归属
-/
def check_4f9d5559754f_7 : Rule :=
  ⟨"科技投入资金的主要来源", .member, "各级财政预算安排的科技三项费、科学事业费和用于科学技术的其他经费，基建预算安排的科研基建费", "企业事业单位投入的科技资金和国家政策扶持留给企业事业单位用于发展科技的资金"⟩
theorem rule_4f9d5559754f_7 (e : Evidence) (i : Position) :
    review check_4f9d5559754f_7 e i = .listed ↔
    e.applies check_4f9d5559754f_7 i (words check_4f9d5559754f_7 i) = .yes ∧
    e.fact check_4f9d5559754f_7 i (words check_4f9d5559754f_7 i) = .yes :=
  positive_iff check_4f9d5559754f_7 e i
example : tests check_4f9d5559754f_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第八条（节选）　红十字会依法开展下列工作：（一）宣传、贯彻《中华人民共和国红十字会法》及有关法律、法规；（二）开展经常性的救灾准备工作、社会募捐和筹措救灾款物；在自然灾害和突发事件中，对伤病人员和其他需要帮助的人员进行救助；
按引导语核对前两项的归属
-/
def check_3f23b75b7416_8 : Rule :=
  ⟨"红十字会依法开展下列工作", .member, "宣传、贯彻《中华人民共和国红十字会法》及有关法律、法规", "开展经常性的救灾准备工作、社会募捐和筹措救灾款物；在自然灾害和突发事件中，对伤病人员和其他需要帮助的人员进行救助"⟩
theorem rule_3f23b75b7416_8 (e : Evidence) (i : Position) :
    review check_3f23b75b7416_8 e i = .listed ↔
    e.applies check_3f23b75b7416_8 i (words check_3f23b75b7416_8 i) = .yes ∧
    e.fact check_3f23b75b7416_8 i (words check_3f23b75b7416_8 i) = .yes :=
  positive_iff check_3f23b75b7416_8 e i
example : tests check_3f23b75b7416_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十二条（节选）　红十字会经费的主要来源：（一）会员缴纳的会费；（二）接受国内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_3f23b75b7416_12 : Rule :=
  ⟨"红十字会经费的主要来源", .member, "会员缴纳的会费", "接受国内外组织和个人捐赠的款物"⟩
theorem rule_3f23b75b7416_12 (e : Evidence) (i : Position) :
    review check_3f23b75b7416_12 e i = .listed ↔
    e.applies check_3f23b75b7416_12 i (words check_3f23b75b7416_12 i) = .yes ∧
    e.fact check_3f23b75b7416_12 i (words check_3f23b75b7416_12 i) = .yes :=
  positive_iff check_3f23b75b7416_12 e i
example : tests check_3f23b75b7416_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十一条（节选）　无加害人、责任人，加害人、责任人无力承担或者暂时无法找到、确认加害人、责任人的，按照下列规定支付相关费用：（一）见义勇为负伤人员参加基本医疗保险，由社会保险经办机构按照有关规定支付相关费用；符合《工伤保险条例》规定并认定为工伤的，其相关费用按照《工伤保险条例》规定支付。不在基本医疗保险、工伤保险支付范围的相关费用，由见义勇为发生地县级人民政府见义勇为专项基金支付；（二）见义勇为负伤人员未参加基本医疗保险、工伤保险的，由见义勇为发生地县级人民政府见义勇为专项基金支付。
按引导语核对前两项的归属
-/
def check_fd11b7e61055_21 : Rule :=
  ⟨"无加害人、责任人，加害人、责任人无力承担或者暂时无法找到、确认加害人、责任人的，按照下列规定支付相关费用", .member, "见义勇为负伤人员参加基本医疗保险，由社会保险经办机构按照有关规定支付相关费用；符合《工伤保险条例》规定并认定为工伤的，其相关费用按照《工伤保险条例》规定支付。不在基本医疗保险、工伤保险支付范围的相关费用，由见义勇为发生地县级人民政府见义勇为专项基金支付", "见义勇为负伤人员未参加基本医疗保险、工伤保险的，由见义勇为发生地县级人民政府见义勇为专项基金支付"⟩
theorem rule_fd11b7e61055_21 (e : Evidence) (i : Position) :
    review check_fd11b7e61055_21 e i = .listed ↔
    e.applies check_fd11b7e61055_21 i (words check_fd11b7e61055_21 i) = .yes ∧
    e.fact check_fd11b7e61055_21 i (words check_fd11b7e61055_21 i) = .yes :=
  positive_iff check_fd11b7e61055_21 e i
example : tests check_fd11b7e61055_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十一条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故的，有证据证明非机动车驾驶人、行人违反道路交通安全法律、法规，机动车驾驶人已经采取必要处置措施的，减轻机动车一方的赔偿责任；超过机动车交通事故责任强制保险责任限额的部分，机动车一方赔偿责任按照下列规定承担：（一）主要责任承担80%；（二）同等责任承担60%；
按引导语核对前两项的归属
-/
def check_38af5d638033_51 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故的，有证据证明非机动车驾驶人、行人违反道路交通安全法律、法规，机动车驾驶人已经采取必要处置措施的，减轻机动车一方的赔偿责任；超过机动车交通事故责任强制保险责任限额的部分，机动车一方赔偿责任按照下列规定承担", .member, "主要责任承担80%", "同等责任承担60%"⟩
theorem rule_38af5d638033_51 (e : Evidence) (i : Position) :
    review check_38af5d638033_51 e i = .listed ↔
    e.applies check_38af5d638033_51 i (words check_38af5d638033_51 i) = .yes ∧
    e.fact check_38af5d638033_51 i (words check_38af5d638033_51 i) = .yes :=
  positive_iff check_38af5d638033_51 e i
example : tests check_38af5d638033_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十四条（节选）　违反本条例在高等级公路上有下列交通违法行为的，依法予以处罚：（一）机动车发生故障和事故时，驾驶人、乘车人未按照规定离开车辆和行车道的，处以10元罚款；（二）拖拉机、电瓶车、轮式专用机械车以及其他设计最高时速低于60公里的机动车进入高等级公路的，处以100元罚款；
按引导语核对前两项的归属
-/
def check_38af5d638033_74 : Rule :=
  ⟨"违反本条例在高等级公路上有下列交通违法行为的，依法予以处罚", .member, "机动车发生故障和事故时，驾驶人、乘车人未按照规定离开车辆和行车道的，处以10元罚款", "拖拉机、电瓶车、轮式专用机械车以及其他设计最高时速低于60公里的机动车进入高等级公路的，处以100元罚款"⟩
theorem rule_38af5d638033_74 (e : Evidence) (i : Position) :
    review check_38af5d638033_74 e i = .listed ↔
    e.applies check_38af5d638033_74 i (words check_38af5d638033_74 i) = .yes ∧
    e.fact check_38af5d638033_74 i (words check_38af5d638033_74 i) = .yes :=
  positive_iff check_38af5d638033_74 e i
example : tests check_38af5d638033_74 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第十六条（节选）　驾驶机动车有下列行为之一的，处以100元罚款：（一）通过有灯控的交叉路口时，不按规定进入导向车道或者不按导向车道标明方向行驶的；（二）通过有灯控的交叉路口时，遇放行信号不依次通过的；
按引导语核对前两项的归属
-/
def check_7470114e96e0_16 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，处以100元罚款", .member, "通过有灯控的交叉路口时，不按规定进入导向车道或者不按导向车道标明方向行驶的", "通过有灯控的交叉路口时，遇放行信号不依次通过的"⟩
theorem rule_7470114e96e0_16 (e : Evidence) (i : Position) :
    review check_7470114e96e0_16 e i = .listed ↔
    e.applies check_7470114e96e0_16 i (words check_7470114e96e0_16 i) = .yes ∧
    e.fact check_7470114e96e0_16 i (words check_7470114e96e0_16 i) = .yes :=
  positive_iff check_7470114e96e0_16 e i
example : tests check_7470114e96e0_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第四十二条（节选）　违反本条例第二十五条和第二十六条规定，有下列行为之一的，由有管辖权的人民政府水行政部门责令其限期改正，造成损失的依法赔偿；情节严重的，可以处以5000元以上５万元以下罚款：（一）不服从有管辖权的人民政府防汛指挥机构的统一管理、调度和指挥的；（二）水库（水电站）泄洪时擅自增大下泄流量的；
按引导语核对前两项的归属
-/
def check_a817a50ad380_42 : Rule :=
  ⟨"违反本条例第二十五条和第二十六条规定，有下列行为之一的，由有管辖权的人民政府水行政部门责令其限期改正，造成损失的依法赔偿；情节严重的，可以处以5000元以上５万元以下罚款", .member, "不服从有管辖权的人民政府防汛指挥机构的统一管理、调度和指挥的", "水库（水电站）泄洪时擅自增大下泄流量的"⟩
theorem rule_a817a50ad380_42 (e : Evidence) (i : Position) :
    review check_a817a50ad380_42 e i = .listed ↔
    e.applies check_a817a50ad380_42 i (words check_a817a50ad380_42 i) = .yes ∧
    e.fact check_a817a50ad380_42 i (words check_a817a50ad380_42 i) = .yes :=
  positive_iff check_a817a50ad380_42 e i
example : tests check_a817a50ad380_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十九条（节选）　下列建设工程应当进行地震安全性评价，并按照地震安全性评价结果确定抗震设防要求：（一）公路、铁路干线的特大桥梁、特长隧道；城市道路上的大跨度桥、高架桥；地下铁道、地下公路、城市快速轨道交通工程；铁路枢纽工程和大中城市的火车站、一级汽车客运站的候车楼；民用航空机场的航管楼、航空站楼；大型港口工程；（二）省、市（州、地）电力调度中心工程，单机300兆瓦以上或者规划容量800兆瓦以上的火力发电厂，装机容量50兆瓦以上的水电工程（含抽水蓄能电站），220千伏以上枢纽变电站（所），500千伏以上线路大跨越塔；
按引导语核对前两项的归属
-/
def check_b1002372d816_19 : Rule :=
  ⟨"下列建设工程应当进行地震安全性评价，并按照地震安全性评价结果确定抗震设防要求", .member, "公路、铁路干线的特大桥梁、特长隧道；城市道路上的大跨度桥、高架桥；地下铁道、地下公路、城市快速轨道交通工程；铁路枢纽工程和大中城市的火车站、一级汽车客运站的候车楼；民用航空机场的航管楼、航空站楼；大型港口工程", "省、市（州、地）电力调度中心工程，单机300兆瓦以上或者规划容量800兆瓦以上的火力发电厂，装机容量50兆瓦以上的水电工程（含抽水蓄能电站），220千伏以上枢纽变电站（所），500千伏以上线路大跨越塔"⟩
theorem rule_b1002372d816_19 (e : Evidence) (i : Position) :
    review check_b1002372d816_19 e i = .listed ↔
    e.applies check_b1002372d816_19 i (words check_b1002372d816_19 i) = .yes ∧
    e.fact check_b1002372d816_19 i (words check_b1002372d816_19 i) = .yes :=
  positive_iff check_b1002372d816_19 e i
example : tests check_b1002372d816_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十一条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当进行抗震性能鉴定，并采取必要的抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
按引导语核对前两项的归属
-/
def check_b1002372d816_21 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当进行抗震性能鉴定，并采取必要的抗震加固措施", .member, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_b1002372d816_21 (e : Evidence) (i : Position) :
    review check_b1002372d816_21 e i = .listed ↔
    e.applies check_b1002372d816_21 i (words check_b1002372d816_21 i) = .yes ∧
    e.fact check_b1002372d816_21 i (words check_b1002372d816_21 i) = .yes :=
  positive_iff check_b1002372d816_21 e i
example : tests check_b1002372d816_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第三十七条（节选）　本条例使用的下列用语，其含义为：（一）抗震设防，是指各类工程结构按照规定的可靠性要求针对可能遭遇的地震危害性所采取的工程和非工程措施。（二）抗震设防要求，是指建设工程抗御地震破坏的准则和在一定风险水准下抗震设计采用的地震烈度或者地震动参数。
按引导语核对前两项的归属
-/
def check_b1002372d816_37 : Rule :=
  ⟨"本条例使用的下列用语，其含义为", .member, "抗震设防，是指各类工程结构按照规定的可靠性要求针对可能遭遇的地震危害性所采取的工程和非工程措施", "抗震设防要求，是指建设工程抗御地震破坏的准则和在一定风险水准下抗震设计采用的地震烈度或者地震动参数"⟩
theorem rule_b1002372d816_37 (e : Evidence) (i : Position) :
    review check_b1002372d816_37 e i = .listed ↔
    e.applies check_b1002372d816_37 i (words check_b1002372d816_37 i) = .yes ∧
    e.fact check_b1002372d816_37 i (words check_b1002372d816_37 i) = .yes :=
  positive_iff check_b1002372d816_37 e i
example : tests check_b1002372d816_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第十条（节选）　未成年人的父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当积极履行下列责任：（一）对未成年人加强社会主义核心价值观教育和预防犯罪教育，树立优良家风；（二）发现未成年人有不良行为的，及时制止并加强管教；
按引导语核对前两项的归属
-/
def check_6cdc7d1cd61b_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当积极履行下列责任", .member, "对未成年人加强社会主义核心价值观教育和预防犯罪教育，树立优良家风", "发现未成年人有不良行为的，及时制止并加强管教"⟩
theorem rule_6cdc7d1cd61b_10 (e : Evidence) (i : Position) :
    review check_6cdc7d1cd61b_10 e i = .listed ↔
    e.applies check_6cdc7d1cd61b_10 i (words check_6cdc7d1cd61b_10 i) = .yes ∧
    e.fact check_6cdc7d1cd61b_10 i (words check_6cdc7d1cd61b_10 i) = .yes :=
  positive_iff check_6cdc7d1cd61b_10 e i
example : tests check_6cdc7d1cd61b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十一条（节选）　风景名胜区内禁止进行下列活动：（一）非法占用风景名胜资源或者风景名胜区土地，擅自改变风景名胜资源性质或者风景名胜区土地使用性质；（二）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
按引导语核对前两项禁止事项
-/
def check_5398ec2875e1_21 : Rule :=
  ⟨"风景名胜区内禁止进行下列活动", .ban, "非法占用风景名胜资源或者风景名胜区土地，擅自改变风景名胜资源性质或者风景名胜区土地使用性质", "开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动"⟩
theorem rule_5398ec2875e1_21 (e : Evidence) (i : Position) :
    review check_5398ec2875e1_21 e i = .prohibited ↔
    e.applies check_5398ec2875e1_21 i (words check_5398ec2875e1_21 i) = .yes ∧
    e.fact check_5398ec2875e1_21 i (words check_5398ec2875e1_21 i) = .yes :=
  positive_iff check_5398ec2875e1_21 e i
example : tests check_5398ec2875e1_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第四十四条（节选）　特许经营权的授予程序：（一）风景名胜区管理机构根据特许经营方案公布特许经营项目、招标条件，进行公开招标；（二）风景名胜区管理机构组织专家根据招标条件，对投标人的投资、经营方案进行审查和评议，选择特许经营权授予对象；
按引导语核对前两项的归属
-/
def check_5398ec2875e1_44 : Rule :=
  ⟨"特许经营权的授予程序", .member, "风景名胜区管理机构根据特许经营方案公布特许经营项目、招标条件，进行公开招标", "风景名胜区管理机构组织专家根据招标条件，对投标人的投资、经营方案进行审查和评议，选择特许经营权授予对象"⟩
theorem rule_5398ec2875e1_44 (e : Evidence) (i : Position) :
    review check_5398ec2875e1_44 e i = .listed ↔
    e.applies check_5398ec2875e1_44 i (words check_5398ec2875e1_44 i) = .yes ∧
    e.fact check_5398ec2875e1_44 i (words check_5398ec2875e1_44 i) = .yes :=
  positive_iff check_5398ec2875e1_44 e i
example : tests check_5398ec2875e1_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第八十九条（节选）　本条例中下列用语的含义：（一）食品生产加工小作坊，是指有固定生产场地、从业人员较少、生产加工规模小、散装或者简易包装的食品生产加工场所。（二）小餐饮，是指达不到国家规定的食品经营许可条件，有固定经营场所，符合餐饮服务基本特征的小餐馆、小吃店、小饮品店等。
按引导语核对前两项的归属
-/
def check_fe71c29d6ed8_89 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "食品生产加工小作坊，是指有固定生产场地、从业人员较少、生产加工规模小、散装或者简易包装的食品生产加工场所", "小餐饮，是指达不到国家规定的食品经营许可条件，有固定经营场所，符合餐饮服务基本特征的小餐馆、小吃店、小饮品店等"⟩
theorem rule_fe71c29d6ed8_89 (e : Evidence) (i : Position) :
    review check_fe71c29d6ed8_89 e i = .listed ↔
    e.applies check_fe71c29d6ed8_89 i (words check_fe71c29d6ed8_89 i) = .yes ∧
    e.fact check_fe71c29d6ed8_89 i (words check_fe71c29d6ed8_89 i) = .yes :=
  positive_iff check_fe71c29d6ed8_89 e i
example : tests check_fe71c29d6ed8_89 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十七条（节选）　违反本条例规定，有下列行为之一的，予以警告，责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款：（一）违反本条例第八条第二款、第十条第二款、第十一条第二款、第十六条第三款、第二十四条规定，未按照要求报送资料或者报备案的；（二）违反本条例第十一条第二款规定，高速公路养护作业施工组织方案和保畅方案未经同意即进行养护作业或者未按照规定公告养护作业施工路段、施工时间、车辆分流路线等信息的；
按引导语核对前两项的归属
-/
def check_286b61528f3a_57 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，予以警告，责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款", .member, "违反本条例第八条第二款、第十条第二款、第十一条第二款、第十六条第三款、第二十四条规定，未按照要求报送资料或者报备案的", "违反本条例第十一条第二款规定，高速公路养护作业施工组织方案和保畅方案未经同意即进行养护作业或者未按照规定公告养护作业施工路段、施工时间、车辆分流路线等信息的"⟩
theorem rule_286b61528f3a_57 (e : Evidence) (i : Position) :
    review check_286b61528f3a_57 e i = .listed ↔
    e.applies check_286b61528f3a_57 i (words check_286b61528f3a_57 i) = .yes ∧
    e.fact check_286b61528f3a_57 i (words check_286b61528f3a_57 i) = .yes :=
  positive_iff check_286b61528f3a_57 e i
example : tests check_286b61528f3a_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
