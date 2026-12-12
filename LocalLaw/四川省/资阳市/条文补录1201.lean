import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十七条（节选）　申请人按照要求补正材料后，应当及时出具办理结果意见，
及时办理
-/
def check_e2b28ad575cd_37 : Rule := ⟨.time, "申请人按照要求补正材料后，", "及时", "出具办理结果意见"⟩
theorem rule_e2b28ad575cd_37 (e : Evidence) :
    review check_e2b28ad575cd_37 e = .complete ↔ fulfilled check_e2b28ad575cd_37 e :=
  complete_iff check_e2b28ad575cd_37 e
example : tests check_e2b28ad575cd_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十条（节选）　市、县（区）监察委员会应当定期抽查核实营商环境建设投诉举报问题处理情况。
周期办理
-/
def check_e2b28ad575cd_40 : Rule := ⟨.period, "市、县（区）监察委员会", "定期", "抽查核实营商环境建设投诉举报问题处理情况"⟩
theorem rule_e2b28ad575cd_40 (e : Evidence) :
    review check_e2b28ad575cd_40 e = .complete ↔ fulfilled check_e2b28ad575cd_40 e :=
  complete_iff check_e2b28ad575cd_40 e
example : tests check_e2b28ad575cd_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十一条（节选）　直接利用、资源化利用企业应当及时将相关协议信息在信息化管理系统登记。
及时办理
-/
def check_5652cb56fbaf_21 : Rule := ⟨.time, "直接利用、资源化利用企业", "及时", "将相关协议信息在信息化管理系统登记"⟩
theorem rule_5652cb56fbaf_21 (e : Evidence) :
    review check_5652cb56fbaf_21 e = .complete ↔ fulfilled check_5652cb56fbaf_21 e :=
  complete_iff check_5652cb56fbaf_21 e
example : tests check_5652cb56fbaf_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第五条（节选）　公安机关交通管理、城市管理行政执法等部门应当向社会公开举报方式，
社会公开
-/
def check_be2d2b58c510_5 : Rule := ⟨.publicNotice, "公安机关交通管理、城市管理行政执法等部门", "向社会", "公开举报方式"⟩
theorem rule_be2d2b58c510_5 (e : Evidence) :
    review check_be2d2b58c510_5 e = .complete ↔ fulfilled check_be2d2b58c510_5 e :=
  complete_iff check_be2d2b58c510_5 e
example : tests check_be2d2b58c510_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第九条（节选）　公安机关交通管理、城市管理行政执法部门应当会同自然资源和规划、住房和城乡建设等部门组织编制机动车停车设施专项规划，
会同办理
-/
def check_be2d2b58c510_9 : Rule := ⟨.joint, "公安机关交通管理、城市管理行政执法部门", "会同自然资源和规划、住房和城乡建设等部门", "组织编制机动车停车设施专项规划"⟩
theorem rule_be2d2b58c510_9 (e : Evidence) :
    review check_be2d2b58c510_9 e = .complete ↔ fulfilled check_be2d2b58c510_9 e :=
  complete_iff check_be2d2b58c510_9 e
example : tests check_be2d2b58c510_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第十一条（节选）　看护人员发现违法犯罪行为或者安全隐患，应当立即采取措施并向相关部门报告。
立即办理
-/
def check_6ddd552e21a3_11 : Rule := ⟨.time, "看护人员发现违法犯罪行为或者安全隐患，", "立即", "采取措施并向相关部门报告"⟩
theorem rule_6ddd552e21a3_11 (e : Evidence) :
    review check_6ddd552e21a3_11 e = .complete ↔ fulfilled check_6ddd552e21a3_11 e :=
  complete_iff check_6ddd552e21a3_11 e
example : tests check_6ddd552e21a3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第十二条（节选）　因自然灾害造成安岳石刻开裂、脱落或者出现危及文物本体安全的险情，安岳石刻保护机构应当及时会同有关部门采取抢救性保护措施。
及时办理
-/
def check_6ddd552e21a3_12 : Rule := ⟨.time, "因自然灾害造成安岳石刻开裂、脱落或者出现危及文物本体安全的险情，安岳石刻保护机构", "及时", "会同有关部门采取抢救性保护措施"⟩
theorem rule_6ddd552e21a3_12 (e : Evidence) :
    review check_6ddd552e21a3_12 e = .complete ↔ fulfilled check_6ddd552e21a3_12 e :=
  complete_iff check_6ddd552e21a3_12 e
example : tests check_6ddd552e21a3_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第二十一条（节选）　安岳县人民政府应当向社会公布开放的安岳石刻名录。
社会公开
-/
def check_6ddd552e21a3_21 : Rule := ⟨.publicNotice, "安岳县人民政府", "向社会", "公布开放的安岳石刻名录"⟩
theorem rule_6ddd552e21a3_21 (e : Evidence) :
    review check_6ddd552e21a3_21 e = .complete ↔ fulfilled check_6ddd552e21a3_21 e :=
  complete_iff check_6ddd552e21a3_21 e
example : tests check_6ddd552e21a3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十一条（节选）　村级河湖长应当按照有关规定开展日常巡查，
依指定依据办理
-/
def check_5ac08cec1af6_11 : Rule := ⟨.basis, "村级河湖长", "按照有关规定", "开展日常巡查"⟩
theorem rule_5ac08cec1af6_11 (e : Evidence) :
    review check_5ac08cec1af6_11 e = .complete ↔ fulfilled check_5ac08cec1af6_11 e :=
  complete_iff check_5ac08cec1af6_11 e
example : tests check_5ac08cec1af6_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十三条（节选）　村级河湖长应当及时收集群众反映的河湖管理保护问题。
及时办理
-/
def check_5ac08cec1af6_13 : Rule := ⟨.time, "村级河湖长", "及时", "收集群众反映的河湖管理保护问题"⟩
theorem rule_5ac08cec1af6_13 (e : Evidence) :
    review check_5ac08cec1af6_13 e = .complete ↔ fulfilled check_5ac08cec1af6_13 e :=
  complete_iff check_5ac08cec1af6_13 e
example : tests check_5ac08cec1af6_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十七条（节选）　对村级河湖长报告的问题，上级河湖长、河长制办公室或者相关部门应当及时反馈处理结果。
及时办理
-/
def check_5ac08cec1af6_17 : Rule := ⟨.time, "对村级河湖长报告的问题，上级河湖长、河长制办公室或者相关部门", "及时", "反馈处理结果"⟩
theorem rule_5ac08cec1af6_17 (e : Evidence) :
    review check_5ac08cec1af6_17 e = .complete ↔ fulfilled check_5ac08cec1af6_17 e :=
  complete_iff check_5ac08cec1af6_17 e
example : tests check_5ac08cec1af6_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十五条（节选）　物业服务人服务质量满意度测评结果和信用情况应当定期向社会公告，
周期办理
-/
def check_8a1feecfd901_45 : Rule := ⟨.period, "物业服务人服务质量满意度测评结果和信用情况", "定期", "向社会公告"⟩
theorem rule_8a1feecfd901_45 (e : Evidence) :
    review check_8a1feecfd901_45 e = .complete ↔ fulfilled check_8a1feecfd901_45 e :=
  complete_iff check_8a1feecfd901_45 e
example : tests check_8a1feecfd901_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
