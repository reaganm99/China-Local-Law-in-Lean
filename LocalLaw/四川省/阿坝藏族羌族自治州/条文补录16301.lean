import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十条（节选）　在维护社会公德方面，遵守下列行为规范：（一）举止文明，着装得体，推广使用普通话；（二）依次排队、有序礼让；
按引导语核对前两项的归属
-/
def check_14bbec03dc81_10 : Rule :=
  ⟨"在维护社会公德方面，遵守下列行为规范", .member, "举止文明，着装得体，推广使用普通话", "依次排队、有序礼让"⟩
theorem rule_14bbec03dc81_10 (e : Evidence) (i : Position) :
    review check_14bbec03dc81_10 e i = .listed ↔
    e.applies check_14bbec03dc81_10 i (words check_14bbec03dc81_10 i) = .yes ∧
    e.fact check_14bbec03dc81_10 i (words check_14bbec03dc81_10 i) = .yes :=
  positive_iff check_14bbec03dc81_10 e i
example : tests check_14bbec03dc81_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十四条（节选）　在维护网络文明方面，遵守下列行为规范：（一）文明上网，理性表达，自觉维护网络秩序；（二）不传播虚假信息或者其他未经证实的信息，不造谣、不信谣、不传谣；
按引导语核对前两项的归属
-/
def check_14bbec03dc81_14 : Rule :=
  ⟨"在维护网络文明方面，遵守下列行为规范", .member, "文明上网，理性表达，自觉维护网络秩序", "不传播虚假信息或者其他未经证实的信息，不造谣、不信谣、不传谣"⟩
theorem rule_14bbec03dc81_14 (e : Evidence) (i : Position) :
    review check_14bbec03dc81_14 e i = .listed ↔
    e.applies check_14bbec03dc81_14 i (words check_14bbec03dc81_14 i) = .yes ∧
    e.fact check_14bbec03dc81_14 i (words check_14bbec03dc81_14 i) = .yes :=
  positive_iff check_14bbec03dc81_14 e i
example : tests check_14bbec03dc81_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十一条（节选）　在交通出行方面，重点治理下列行为：（一）驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，不礼让行人，违法占用应急车道；（二）驾驶非机动车不按照交通规则通行，不按照规定停放；
按引导语核对前两项的归属
-/
def check_14bbec03dc81_21 : Rule :=
  ⟨"在交通出行方面，重点治理下列行为", .member, "驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，不礼让行人，违法占用应急车道", "驾驶非机动车不按照交通规则通行，不按照规定停放"⟩
theorem rule_14bbec03dc81_21 (e : Evidence) (i : Position) :
    review check_14bbec03dc81_21 e i = .listed ↔
    e.applies check_14bbec03dc81_21 i (words check_14bbec03dc81_21 i) = .yes ∧
    e.fact check_14bbec03dc81_21 i (words check_14bbec03dc81_21 i) = .yes :=
  positive_iff check_14bbec03dc81_21 e i
example : tests check_14bbec03dc81_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十二条（节选）　在维护城乡社区文明方面，重点治理下列行为：（一）占用楼道、屋顶等公共区域堆放物品；（二）违法搭建，占用绿地、空地、通道等公共区域；
按引导语核对前两项的归属
-/
def check_14bbec03dc81_22 : Rule :=
  ⟨"在维护城乡社区文明方面，重点治理下列行为", .member, "占用楼道、屋顶等公共区域堆放物品", "违法搭建，占用绿地、空地、通道等公共区域"⟩
theorem rule_14bbec03dc81_22 (e : Evidence) (i : Position) :
    review check_14bbec03dc81_22 e i = .listed ↔
    e.applies check_14bbec03dc81_22 i (words check_14bbec03dc81_22 i) = .yes ∧
    e.fact check_14bbec03dc81_22 i (words check_14bbec03dc81_22 i) = .yes :=
  positive_iff check_14bbec03dc81_22 e i
example : tests check_14bbec03dc81_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十三条（节选）　在生态文明方面，重点治理下列行为：（一）向河流、湖泊、湿地等水体超标排放污水、倾倒垃圾，违规占用堤岸、滩涂或者采挖砂石；（二）违反森林草原防火有关规定的野外用火行为；
按引导语核对前两项的归属
-/
def check_14bbec03dc81_23 : Rule :=
  ⟨"在生态文明方面，重点治理下列行为", .member, "向河流、湖泊、湿地等水体超标排放污水、倾倒垃圾，违规占用堤岸、滩涂或者采挖砂石", "违反森林草原防火有关规定的野外用火行为"⟩
theorem rule_14bbec03dc81_23 (e : Evidence) (i : Position) :
    review check_14bbec03dc81_23 e i = .listed ↔
    e.applies check_14bbec03dc81_23 i (words check_14bbec03dc81_23 i) = .yes ∧
    e.fact check_14bbec03dc81_23 i (words check_14bbec03dc81_23 i) = .yes :=
  positive_iff check_14bbec03dc81_23 e i
example : tests check_14bbec03dc81_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十四条（节选）　文物保护单位的保护范围内禁止下列行为：（一）刻划、涂污、损坏文物;（二）刻划、涂污、损毁或者擅自移动文物保护单位标识、保护界桩和其他保护设施;
按引导语核对前两项禁止事项
-/
def check_af0ef165764b_14 : Rule :=
  ⟨"文物保护单位的保护范围内禁止下列行为", .ban, "刻划、涂污、损坏文物", "刻划、涂污、损毁或者擅自移动文物保护单位标识、保护界桩和其他保护设施"⟩
theorem rule_af0ef165764b_14 (e : Evidence) (i : Position) :
    review check_af0ef165764b_14 e i = .prohibited ↔
    e.applies check_af0ef165764b_14 i (words check_af0ef165764b_14 i) = .yes ∧
    e.fact check_af0ef165764b_14 i (words check_af0ef165764b_14 i) = .yes :=
  positive_iff check_af0ef165764b_14 e i
example : tests check_af0ef165764b_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十三条（节选）　博物馆、图书馆、展览馆、宗教活动场所等文物收藏单位应当遵守下列规定：（一）接受文物行政、应急管理、宗教事务等部门和公安机关的检查、监督和指导，并为其工作人员履行职责提供方便。（二）文物藏品对外交流、展示、展览前，应当依法向文物行政部门备案；宗教活动场所作为文物收藏单位的，其文物对外交流、展示、展览前还应当向当地宗教事务部门备案。
按引导语核对前两项义务
-/
def check_af0ef165764b_23 : Rule :=
  ⟨"博物馆、图书馆、展览馆、宗教活动场所等文物收藏单位应当遵守下列规定", .must, "接受文物行政、应急管理、宗教事务等部门和公安机关的检查、监督和指导，并为其工作人员履行职责提供方便", "文物藏品对外交流、展示、展览前，应当依法向文物行政部门备案；宗教活动场所作为文物收藏单位的，其文物对外交流、展示、展览前还应当向当地宗教事务部门备案"⟩
theorem rule_af0ef165764b_23 (e : Evidence) (i : Position) :
    review check_af0ef165764b_23 e i = .fulfilled ↔
    e.applies check_af0ef165764b_23 i (words check_af0ef165764b_23 i) = .yes ∧
    e.fact check_af0ef165764b_23 i (words check_af0ef165764b_23 i) = .yes :=
  positive_iff check_af0ef165764b_23 e i
example : tests check_af0ef165764b_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十九条（节选）　发生下列森林草原火灾之一的，县（市）森林草原防灭火指挥机构应当立即报告自治州森林草原防灭火指挥机构：（一）发生在省、州、县（市）交界地区的；（二）发生在原始森林以及国家公园、风景名胜区、自然保护区等自然保护地的；
按引导语核对前两项的归属
-/
def check_16a9b8ecc40f_29 : Rule :=
  ⟨"发生下列森林草原火灾之一的，县（市）森林草原防灭火指挥机构应当立即报告自治州森林草原防灭火指挥机构", .member, "发生在省、州、县（市）交界地区的", "发生在原始森林以及国家公园、风景名胜区、自然保护区等自然保护地的"⟩
theorem rule_16a9b8ecc40f_29 (e : Evidence) (i : Position) :
    review check_16a9b8ecc40f_29 e i = .listed ↔
    e.applies check_16a9b8ecc40f_29 i (words check_16a9b8ecc40f_29 i) = .yes ∧
    e.fact check_16a9b8ecc40f_29 i (words check_16a9b8ecc40f_29 i) = .yes :=
  positive_iff check_16a9b8ecc40f_29 e i
example : tests check_16a9b8ecc40f_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十七条（节选）　自治州、县（市）人民政府有关部门及其工作人员在履行森林草原防灭火职责中滥用职权、失职渎职有下列情形之一的，由有权机关责令改正，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未落实森林草原防灭火责任制，造成森林草原火灾的；（二）未按照规定编制或者修订森林草原火灾应急预案，或者未按照规定启动、实施森林草原火灾应急预案的；
按引导语核对前两项的归属
-/
def check_16a9b8ecc40f_47 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门及其工作人员在履行森林草原防灭火职责中滥用职权、失职渎职有下列情形之一的，由有权机关责令改正，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未落实森林草原防灭火责任制，造成森林草原火灾的", "未按照规定编制或者修订森林草原火灾应急预案，或者未按照规定启动、实施森林草原火灾应急预案的"⟩
theorem rule_16a9b8ecc40f_47 (e : Evidence) (i : Position) :
    review check_16a9b8ecc40f_47 e i = .listed ↔
    e.applies check_16a9b8ecc40f_47 i (words check_16a9b8ecc40f_47 i) = .yes ∧
    e.fact check_16a9b8ecc40f_47 i (words check_16a9b8ecc40f_47 i) = .yes :=
  positive_iff check_16a9b8ecc40f_47 e i
example : tests check_16a9b8ecc40f_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
