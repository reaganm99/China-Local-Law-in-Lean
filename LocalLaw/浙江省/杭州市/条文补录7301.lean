import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三条（节选）　本条例所称的人民调解，是指人民调解委员会依据法律、法规、规章、政策以及社会公德，通过说服教育和劝导协商的方法，在当事人双方自愿平等和互相谅解的基础上，解决民间纠纷的活动。
定义的属类与限定语核对
-/
def check_dffff1f9936f_3 : Rule :=
  ⟨"人民调解", "人民调解委员会依据法律、法规、规章、政策以及社会公德，通过说服教育和劝导协商的方法，在当事人双方自愿平等和互相谅解的基础上，解决民间纠纷", "活动", []⟩
theorem rule_dffff1f9936f_3 (e : Evidence) :
    review check_dffff1f9936f_3 e = .matched ↔ fits check_dffff1f9936f_3 e :=
  matched_iff check_dffff1f9936f_3 e
example : tests check_dffff1f9936f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第三条（节选）　本条例所称的公共汽车客运，是指利用公共汽（电）车及公共汽车客运服务设施，在市、县（市）人民政府确定的范围内，按照固定的线路、站点、车次和时间运行，按照价格主管部门核定的收费标准收费，为社会公众提供基本出行服务且具有社会公益性的客运方式。
定义的属类与限定语核对
-/
def check_817154cf3755_3 : Rule :=
  ⟨"公共汽车客运", "利用公共汽（电）车及公共汽车客运服务设施，在市、县（市）人民政府确定的范围内，按照固定的线路、站点、车次和时间运行，按照价格主管部门核定的收费标准收费，为社会公众提供基本出行服务且具有社会公益性", "客运方式", []⟩
theorem rule_817154cf3755_3 (e : Evidence) :
    review check_817154cf3755_3 e = .matched ↔ fits check_817154cf3755_3 e :=
  matched_iff check_817154cf3755_3 e
example : tests check_817154cf3755_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四十五条（节选）　本条例所称公房管理部门直管公房或者单位自管公房的承租人，是指与公房管理部门或者单位自管公房所有权人存在租赁关系，并且承租的房屋计入职工享受实物分房面积核定范围、执行政府规定的公有住房租金标准的个人。
定义的属类与限定语核对
-/
def check_054605e2efb7_45 : Rule :=
  ⟨"公房管理部门直管公房或者单位自管公房的承租人", "与公房管理部门或者单位自管公房所有权人存在租赁关系，并且承租的房屋计入职工享受实物分房面积核定范围、执行政府规定的公有住房租金标准", "个人", []⟩
theorem rule_054605e2efb7_45 (e : Evidence) :
    review check_054605e2efb7_45 e = .matched ↔ fits check_054605e2efb7_45 e :=
  matched_iff check_054605e2efb7_45 e
example : tests check_054605e2efb7_45 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第四十四条（节选）　本规定所称挂牌出让国有土地使用权，是指出让人发布挂牌公告，按公告规定的期限将拟出让宗地的交易条件在指定的土地交易场所挂牌公布，接受竞买人的报价申请并更新挂牌价格，根据挂牌期限截止时的出价结果确定土地使用人的行为。
定义的属类与限定语核对
-/
def check_05bb26118c4f_44 : Rule :=
  ⟨"挂牌出让国有土地使用权", "出让人发布挂牌公告，按公告规定的期限将拟出让宗地的交易条件在指定的土地交易场所挂牌公布，接受竞买人的报价申请并更新挂牌价格，根据挂牌期限截止时的出价结果确定土地使用人", "行为", []⟩
theorem rule_05bb26118c4f_44 (e : Evidence) :
    review check_05bb26118c4f_44 e = .matched ↔ fits check_05bb26118c4f_44 e :=
  matched_iff check_05bb26118c4f_44 e
example : tests check_05bb26118c4f_44 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第四十四条（节选）　本条例所称市政公用事业监管机构，是指市政府确定的市政公用行业监管机构。
定义的属类与限定语核对
-/
def check_e7856c8760e3_44 : Rule :=
  ⟨"市政公用事业监管机构", "市政府确定", "市政公用行业监管机构", []⟩
theorem rule_e7856c8760e3_44 (e : Evidence) :
    review check_e7856c8760e3_44 e = .matched ↔ fits check_e7856c8760e3_44 e :=
  matched_iff check_e7856c8760e3_44 e
example : tests check_e7856c8760e3_44 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第三条（节选）　本条例所称志愿服务是指出于本人自愿，经志愿服务组织安排，无偿为社会和他人提供服务与帮助的行为。
定义的属类与限定语核对
-/
def check_1798c800d825_3 : Rule :=
  ⟨"志愿服务", "出于本人自愿，经志愿服务组织安排，无偿为社会和他人提供服务与帮助", "行为", []⟩
theorem rule_1798c800d825_3 (e : Evidence) :
    review check_1798c800d825_3 e = .matched ↔ fits check_1798c800d825_3 e :=
  matched_iff check_1798c800d825_3 e
example : tests check_1798c800d825_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第二条（节选）　本条例所称法律援助，是指县级以上人民政府设立在司法行政部门的法律援助机构组织的法律服务机构及法律援助人员，为经济困难或者特殊案件的当事人提供无偿的法律服务。
定义的属类与限定语核对
-/
def check_d8f27f9cc890_2 : Rule :=
  ⟨"法律援助", "县级以上人民政府设立在司法行政部门的法律援助机构组织的法律服务机构及法律援助人员，为经济困难或者特殊案件的当事人提供无偿", "法律服务", []⟩
theorem rule_d8f27f9cc890_2 (e : Evidence) :
    review check_d8f27f9cc890_2 e = .matched ↔ fits check_d8f27f9cc890_2 e :=
  matched_iff check_d8f27f9cc890_2 e
example : tests check_d8f27f9cc890_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第二条（节选）　本规定所称流动人口，是指在本市市区居住的非本市市区户籍人员。
定义的属类与限定语核对
-/
def check_d2bfdacd0b66_2 : Rule :=
  ⟨"流动人口", "在本市市区居住", "非本市市区户籍人员", []⟩
theorem rule_d2bfdacd0b66_2 (e : Evidence) :
    review check_d2bfdacd0b66_2 e = .matched ↔ fits check_d2bfdacd0b66_2 e :=
  matched_iff check_d2bfdacd0b66_2 e
example : tests check_d2bfdacd0b66_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第二条（节选）　本条例所称绩效管理，是指根据本行政区域的发展目标和绩效责任单位履行的职责设定绩效目标，实施日常监控，并对目标的完成情况和实际效果进行综合考核评价，以达到绩效不断提升的全过程管理。
定义的属类与限定语核对
-/
def check_1fa10459c64f_2 : Rule :=
  ⟨"绩效管理", "根据本行政区域的发展目标和绩效责任单位履行的职责设定绩效目标，实施日常监控，并对目标的完成情况和实际效果进行综合考核评价，以达到绩效不断提升", "全过程管理", []⟩
theorem rule_1fa10459c64f_2 (e : Evidence) :
    review check_1fa10459c64f_2 e = .matched ↔ fits check_1fa10459c64f_2 e :=
  matched_iff check_1fa10459c64f_2 e
example : tests check_1fa10459c64f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三条（节选）　本条例所称跨境电子商务，是指分属不同关境的交易主体进行的，或者交易标的跨越关境的电子商务活动。
定义的属类与限定语核对
-/
def check_1397956036ca_3 : Rule :=
  ⟨"跨境电子商务", "分属不同关境的交易主体进行的，或者交易标的跨越关境", "电子商务活动", []⟩
theorem rule_1397956036ca_3 (e : Evidence) :
    review check_1397956036ca_3 e = .matched ↔ fits check_1397956036ca_3 e :=
  matched_iff check_1397956036ca_3 e
example : tests check_1397956036ca_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
