import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第九条（节选）　组织编制、修改国土空间详细规划涉及中小学校、幼儿园规划建设的，报请批准前应当书面征求教育主管部门的意见，
书面方式
-/
def check_b5a4d57e07a4_9 : Rule := ⟨.written, "组织编制、修改国土空间详细规划涉及中小学校、幼儿园规划建设的，报请批准前", "书面", "征求教育主管部门的意见"⟩
theorem rule_b5a4d57e07a4_9 (e : Evidence) :
    review check_b5a4d57e07a4_9 e = .complete ↔ fulfilled check_b5a4d57e07a4_9 e :=
  complete_iff check_b5a4d57e07a4_9 e
example : tests check_b5a4d57e07a4_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十一条（节选）　因法定情形修改国土空间详细规划涉及规划预留的中小学校、幼儿园建设用地调整的，报请批准前应当书面征求教育主管部门的意见，
书面方式
-/
def check_b5a4d57e07a4_11 : Rule := ⟨.written, "因法定情形修改国土空间详细规划涉及规划预留的中小学校、幼儿园建设用地调整的，报请批准前", "书面", "征求教育主管部门的意见"⟩
theorem rule_b5a4d57e07a4_11 (e : Evidence) :
    review check_b5a4d57e07a4_11 e = .complete ↔ fulfilled check_b5a4d57e07a4_11 e :=
  complete_iff check_b5a4d57e07a4_11 e
example : tests check_b5a4d57e07a4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十八条（节选）　配建中小学校、幼儿园的建设、勘察、设计、监理、施工等单位，应当按照有关法律、法规的规定承担质量安全保证责任。
依指定依据办理
-/
def check_b5a4d57e07a4_28 : Rule := ⟨.basis, "配建中小学校、幼儿园的建设、勘察、设计、监理、施工等单位，", "按照有关法律、法规的规定", "承担质量安全保证责任"⟩
theorem rule_b5a4d57e07a4_28 (e : Evidence) :
    review check_b5a4d57e07a4_28 e = .complete ↔ fulfilled check_b5a4d57e07a4_28 e :=
  complete_iff check_b5a4d57e07a4_28 e
example : tests check_b5a4d57e07a4_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第十五条（节选）　公园主要园路、出入口、游憩和服务建筑及公共厕所等处应当按照国家规定的标准设置无障碍设施，
依指定依据办理
-/
def check_e0227a6c11db_15 : Rule := ⟨.basis, "公园主要园路、出入口、游憩和服务建筑及公共厕所等处", "按照国家规定的标准", "设置无障碍设施"⟩
theorem rule_e0227a6c11db_15 (e : Evidence) :
    review check_e0227a6c11db_15 e = .complete ↔ fulfilled check_e0227a6c11db_15 e :=
  complete_iff check_e0227a6c11db_15 e
example : tests check_e0227a6c11db_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十七条（节选）　收费公园应当按照有关规定对老年人、儿童、残疾人、现役军人、教师和学生等游人实行免费或者优惠。
依指定依据办理
-/
def check_e0227a6c11db_27 : Rule := ⟨.basis, "收费公园", "按照有关规定", "对老年人、儿童、残疾人、现役军人、教师和学生等游人实行免费或者优惠"⟩
theorem rule_e0227a6c11db_27 (e : Evidence) :
    review check_e0227a6c11db_27 e = .complete ↔ fulfilled check_e0227a6c11db_27 e :=
  complete_iff check_e0227a6c11db_27 e
example : tests check_e0227a6c11db_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第八条（节选）　政务服务大厅、医疗机构、大型商场、机场、车站、景区景点等公共场所经营管理单位，应当按照有关规定配备母婴室、爱心座椅、轮椅、自动体外除颤器等设施，
依指定依据办理
-/
def check_0dba877a5a9f_8 : Rule := ⟨.basis, "政务服务大厅、医疗机构、大型商场、机场、车站、景区景点等公共场所经营管理单位，", "按照有关规定", "配备母婴室、爱心座椅、轮椅、自动体外除颤器等设施"⟩
theorem rule_0dba877a5a9f_8 (e : Evidence) :
    review check_0dba877a5a9f_8 e = .complete ↔ fulfilled check_0dba877a5a9f_8 e :=
  complete_iff check_0dba877a5a9f_8 e
example : tests check_0dba877a5a9f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第二十五条（节选）　公安机关交通管理部门根据重大节假日、大型活动、道路施工、市政建设或者其他特殊情况的需要，对道路临时停车泊位进行临时调整的，应当及时将调整情况向社会公告。
及时办理
-/
def check_1c2267857186_25 : Rule := ⟨.time, "公安机关交通管理部门根据重大节假日、大型活动、道路施工、市政建设或者其他特殊情况的需要，对道路临时停车泊位进行临时调整的，", "及时", "将调整情况向社会公告"⟩
theorem rule_1c2267857186_25 (e : Evidence) :
    review check_1c2267857186_25 e = .complete ↔ fulfilled check_1c2267857186_25 e :=
  complete_iff check_1c2267857186_25 e
example : tests check_1c2267857186_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第六条（节选）　各级河湖长应当按照有关规定履行河道保护管理相应职责。
依指定依据办理
-/
def check_6dc159cc91c3_6 : Rule := ⟨.basis, "各级河湖长", "按照有关规定", "履行河道保护管理相应职责"⟩
theorem rule_6dc159cc91c3_6 (e : Evidence) :
    review check_6dc159cc91c3_6 e = .complete ↔ fulfilled check_6dc159cc91c3_6 e :=
  complete_iff check_6dc159cc91c3_6 e
example : tests check_6dc159cc91c3_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十三条（节选）　市、区水务主管部门应当会同其他主管部门开展河道整治。
会同办理
-/
def check_6dc159cc91c3_13 : Rule := ⟨.joint, "市、区水务主管部门", "会同其他主管部门", "开展河道整治"⟩
theorem rule_6dc159cc91c3_13 (e : Evidence) :
    review check_6dc159cc91c3_13 e = .complete ↔ fulfilled check_6dc159cc91c3_13 e :=
  complete_iff check_6dc159cc91c3_13 e
example : tests check_6dc159cc91c3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十八条（节选）　市、区水务主管部门应当定期组织河道堤岸的安全检查，
周期办理
-/
def check_6dc159cc91c3_18 : Rule := ⟨.period, "市、区水务主管部门", "定期", "组织河道堤岸的安全检查"⟩
theorem rule_6dc159cc91c3_18 (e : Evidence) :
    review check_6dc159cc91c3_18 e = .complete ↔ fulfilled check_6dc159cc91c3_18 e :=
  complete_iff check_6dc159cc91c3_18 e
example : tests check_6dc159cc91c3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十六条（节选）　有关单位应当及时受理、调查举报事项，
及时办理
-/
def check_d457c7ee24ad_36 : Rule := ⟨.time, "有关单位", "及时", "受理、调查举报事项"⟩
theorem rule_d457c7ee24ad_36 (e : Evidence) :
    review check_d457c7ee24ad_36 e = .complete ↔ fulfilled check_d457c7ee24ad_36 e :=
  complete_iff check_d457c7ee24ad_36 e
example : tests check_d457c7ee24ad_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第二十四条（节选）　电梯检验、检测机构和开展自行检测的电梯使用单位、维护保养单位，应当按照法律、法规和安全技术规范规定开展检验、检测工作，
依指定依据办理
-/
def check_c81e1785719e_24 : Rule := ⟨.basis, "电梯检验、检测机构和开展自行检测的电梯使用单位、维护保养单位，", "按照法律、法规和安全技术规范规定", "开展检验、检测工作"⟩
theorem rule_c81e1785719e_24 (e : Evidence) :
    review check_c81e1785719e_24 e = .complete ↔ fulfilled check_c81e1785719e_24 e :=
  complete_iff check_c81e1785719e_24 e
example : tests check_c81e1785719e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第二十七条（节选）　市场监督管理部门接到电梯事故报告后，应当立即赶赴现场，
立即办理
-/
def check_c81e1785719e_27 : Rule := ⟨.time, "市场监督管理部门接到电梯事故报告后，", "立即", "赶赴现场"⟩
theorem rule_c81e1785719e_27 (e : Evidence) :
    review check_c81e1785719e_27 e = .complete ↔ fulfilled check_c81e1785719e_27 e :=
  complete_iff check_c81e1785719e_27 e
example : tests check_c81e1785719e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第十五条（节选）　活动结束后，应当及时清理场地，
及时办理
-/
def check_0ceddbb4cf84_15 : Rule := ⟨.time, "活动结束后，", "及时", "清理场地"⟩
theorem rule_0ceddbb4cf84_15 (e : Evidence) :
    review check_0ceddbb4cf84_15 e = .complete ↔ fulfilled check_0ceddbb4cf84_15 e :=
  complete_iff check_0ceddbb4cf84_15 e
example : tests check_0ceddbb4cf84_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
