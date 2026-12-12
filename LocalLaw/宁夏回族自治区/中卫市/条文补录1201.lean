import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第五十五条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和本自治区地方性法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止有关法规的建议。
及时办理
-/
def check_14fac2b78656_55 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和本自治区地方性法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止有关法规的建议"⟩
theorem rule_14fac2b78656_55 (e : Evidence) :
    review check_14fac2b78656_55 e = .complete ↔ fulfilled check_14fac2b78656_55 e :=
  complete_iff check_14fac2b78656_55 e
example : tests check_14fac2b78656_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第二十六条（节选）　发展改革部门应当定期进行评估，
周期办理
-/
def check_be880f346a46_26 : Rule := ⟨.period, "发展改革部门", "定期", "进行评估"⟩
theorem rule_be880f346a46_26 (e : Evidence) :
    review check_be880f346a46_26 e = .complete ↔ fulfilled check_be880f346a46_26 e :=
  complete_iff check_be880f346a46_26 e
example : tests check_be880f346a46_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第二十条（节选）　犬只伤害他人的，养犬人或者管理人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_b8e19ce71264_20 : Rule := ⟨.time, "犬只伤害他人的，养犬人或者管理人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_b8e19ce71264_20 (e : Evidence) :
    review check_b8e19ce71264_20 e = .complete ↔ fulfilled check_b8e19ce71264_20 e :=
  complete_iff check_b8e19ce71264_20 e
example : tests check_b8e19ce71264_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第二十五条（节选）　车站、医院、大型商场、旅游景区、体育场馆等公共场所经营管理单位，应当根据有关规定配备爱心座椅、轮椅、母婴室等便民设施。
依指定依据办理
-/
def check_3f5cbf1f075b_25 : Rule := ⟨.basis, "车站、医院、大型商场、旅游景区、体育场馆等公共场所经营管理单位，", "根据有关规定", "配备爱心座椅、轮椅、母婴室等便民设施"⟩
theorem rule_3f5cbf1f075b_25 (e : Evidence) :
    review check_3f5cbf1f075b_25 e = .complete ↔ fulfilled check_3f5cbf1f075b_25 e :=
  complete_iff check_3f5cbf1f075b_25 e
example : tests check_3f5cbf1f075b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十一条（节选）　市、县（区）人民政府自然资源主管部门应当会同有关部门开展本行政区域内湿地资源调查评价工作，
会同办理
-/
def check_cbccb66906a4_11 : Rule := ⟨.joint, "市、县（区）人民政府自然资源主管部门", "会同有关部门", "开展本行政区域内湿地资源调查评价工作"⟩
theorem rule_cbccb66906a4_11 (e : Evidence) :
    review check_cbccb66906a4_11 e = .complete ↔ fulfilled check_cbccb66906a4_11 e :=
  complete_iff check_cbccb66906a4_11 e
example : tests check_cbccb66906a4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十六条（节选）　乡（镇）人民政府、村（居）民委员会对破坏湿地的行为，应当及时劝阻、制止，
及时办理
-/
def check_cbccb66906a4_26 : Rule := ⟨.time, "乡（镇）人民政府、村（居）民委员会对破坏湿地的行为，", "及时", "劝阻、制止"⟩
theorem rule_cbccb66906a4_26 (e : Evidence) :
    review check_cbccb66906a4_26 e = .complete ↔ fulfilled check_cbccb66906a4_26 e :=
  complete_iff check_cbccb66906a4_26 e
example : tests check_cbccb66906a4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
