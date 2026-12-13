import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第九条（节选）　倡导下列社会互助文明行为：（一）关爱孤寡空巢老人、留守儿童、失独家庭、残疾人、外来务工人员及其未成年子女等特殊群体；（二）参与社区建设、扶贫助残、应急救助、环境保护等慈善、志愿服务活动；
按共同前提逐项核对前两项归属
-/
def check_e183ce488332_9 : Rule :=
  ⟨"倡导下列社会互助文明行为", .member, "关爱孤寡空巢老人、留守儿童、失独家庭、残疾人、外来务工人员及其未成年子女等特殊群体", "参与社区建设、扶贫助残、应急救助、环境保护等慈善、志愿服务活动"⟩
theorem rule_e183ce488332_9 (e : Evidence) (i : Position) :
    review check_e183ce488332_9 e i = .listed ↔
    e.applies check_e183ce488332_9 i (words check_e183ce488332_9 i) = .yes ∧
    e.fact check_e183ce488332_9 i (words check_e183ce488332_9 i) = .yes :=
  positive_iff check_e183ce488332_9 e i
example : tests check_e183ce488332_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十九条（节选）　生活垃圾收集、运输单位应当及时对生活垃圾进行分类收集、运输：（一）对可回收物、有害垃圾、大件垃圾实行定期或者预约收集、运输；（二）对厨余垃圾实行每日收集、运输；
按共同前提逐项核对前两项归属
-/
def check_9a13eacbc090_29 : Rule :=
  ⟨"生活垃圾收集、运输单位应当及时对生活垃圾进行分类收集、运输", .member, "对可回收物、有害垃圾、大件垃圾实行定期或者预约收集、运输", "对厨余垃圾实行每日收集、运输"⟩
theorem rule_9a13eacbc090_29 (e : Evidence) (i : Position) :
    review check_9a13eacbc090_29 e i = .listed ↔
    e.applies check_9a13eacbc090_29 i (words check_9a13eacbc090_29 i) = .yes ∧
    e.fact check_9a13eacbc090_29 i (words check_9a13eacbc090_29 i) = .yes :=
  positive_iff check_9a13eacbc090_29 e i
example : tests check_9a13eacbc090_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第九条（节选）　符合下列条件的医院，市、县（市）卫生行政主管部门应当将其确定为急救网络医院，统一向社会公布：（一）设有急诊科的二级以上综合（中）医院和三级专科医院；（二）具备一定的综合救治能力；
按共同前提逐项核对前两项归属
-/
def check_83b81b3316f7_9 : Rule :=
  ⟨"符合下列条件的医院，市、县（市）卫生行政主管部门应当将其确定为急救网络医院，统一向社会公布", .member, "设有急诊科的二级以上综合（中）医院和三级专科医院", "具备一定的综合救治能力"⟩
theorem rule_83b81b3316f7_9 (e : Evidence) (i : Position) :
    review check_83b81b3316f7_9 e i = .listed ↔
    e.applies check_83b81b3316f7_9 i (words check_83b81b3316f7_9 i) = .yes ∧
    e.fact check_83b81b3316f7_9 i (words check_83b81b3316f7_9 i) = .yes :=
  positive_iff check_83b81b3316f7_9 e i
example : tests check_83b81b3316f7_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
