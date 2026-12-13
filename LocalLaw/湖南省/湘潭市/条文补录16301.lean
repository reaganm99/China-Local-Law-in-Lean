import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十七条（节选）　在历史文化街区核心保护范围内进行建设等活动，应当符合历史文化街区保护规划以及下列规定：(一)不得进行与保护无关的建设活动，但新建、扩建必要的基础设施和公共服务设施除外;(二)拆除历史建筑以外的建(构)筑物或者其他设施的，应当经市、县(市)住房和城乡建设行政主管部门会同同级文物行政主管部门批准；
按引导语核对前两项的归属
-/
def check_082a4fa46c50_27 : Rule :=
  ⟨"在历史文化街区核心保护范围内进行建设等活动，应当符合历史文化街区保护规划以及下列规定", .member, "不得进行与保护无关的建设活动，但新建、扩建必要的基础设施和公共服务设施除外", "拆除历史建筑以外的建(构)筑物或者其他设施的，应当经市、县(市)住房和城乡建设行政主管部门会同同级文物行政主管部门批准"⟩
theorem rule_082a4fa46c50_27 (e : Evidence) (i : Position) :
    review check_082a4fa46c50_27 e i = .listed ↔
    e.applies check_082a4fa46c50_27 i (words check_082a4fa46c50_27 i) = .yes ∧
    e.fact check_082a4fa46c50_27 i (words check_082a4fa46c50_27 i) = .yes :=
  positive_iff check_082a4fa46c50_27 e i
example : tests check_082a4fa46c50_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第四十三条（节选）　国家工作人员有下列情形之一的，由其所在单位、监察机关或者上级主管部门给予处分;构成犯罪的，依法追究刑事责任：(一)未按照法律、法规规定对城市绿化事项进行审批的;(二)挤占、挪用、贪污绿化赔偿费、绿化补偿费的;
按引导语核对前两项的归属
-/
def check_5ac078019551_43 : Rule :=
  ⟨"国家工作人员有下列情形之一的，由其所在单位、监察机关或者上级主管部门给予处分;构成犯罪的，依法追究刑事责任", .member, "未按照法律、法规规定对城市绿化事项进行审批的", "挤占、挪用、贪污绿化赔偿费、绿化补偿费的"⟩
theorem rule_5ac078019551_43 (e : Evidence) (i : Position) :
    review check_5ac078019551_43 e i = .listed ↔
    e.applies check_5ac078019551_43 i (words check_5ac078019551_43 i) = .yes ∧
    e.fact check_5ac078019551_43 i (words check_5ac078019551_43 i) = .yes :=
  positive_iff check_5ac078019551_43 e i
example : tests check_5ac078019551_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第六条（节选）　倡导践行下列文明行为规范：（一）勤俭节约，崇尚朴素，抵制奢靡之风；（二）礼貌用语，不争吵谩骂、不说脏话粗话；
按引导语核对前两项的归属
-/
def check_d06fbeb054ee_6 : Rule :=
  ⟨"倡导践行下列文明行为规范", .member, "勤俭节约，崇尚朴素，抵制奢靡之风", "礼貌用语，不争吵谩骂、不说脏话粗话"⟩
theorem rule_d06fbeb054ee_6 (e : Evidence) (i : Position) :
    review check_d06fbeb054ee_6 e i = .listed ↔
    e.applies check_d06fbeb054ee_6 i (words check_d06fbeb054ee_6 i) = .yes ∧
    e.fact check_d06fbeb054ee_6 i (words check_d06fbeb054ee_6 i) = .yes :=
  positive_iff check_d06fbeb054ee_6 e i
example : tests check_d06fbeb054ee_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十八条（节选）　城市环境卫生治理应当符合以下要求：（一）城市街道、广场、车站等公共区域干净整洁；（二）公共厕所、垃圾转运站和垃圾箱设置满足需要、布局合理、管理规范；
按引导语核对前两项义务
-/
def check_5665a8b31a23_18 : Rule :=
  ⟨"城市环境卫生治理应当符合以下要求", .must, "城市街道、广场、车站等公共区域干净整洁", "公共厕所、垃圾转运站和垃圾箱设置满足需要、布局合理、管理规范"⟩
theorem rule_5665a8b31a23_18 (e : Evidence) (i : Position) :
    review check_5665a8b31a23_18 e i = .fulfilled ↔
    e.applies check_5665a8b31a23_18 i (words check_5665a8b31a23_18 i) = .yes ∧
    e.fact check_5665a8b31a23_18 i (words check_5665a8b31a23_18 i) = .yes :=
  positive_iff check_5665a8b31a23_18 e i
example : tests check_5665a8b31a23_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
