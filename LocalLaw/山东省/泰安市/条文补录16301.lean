import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十七条（节选）　用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：（一）擅自在室内供热设施上安装放水阀、排气阀或者换热装置。（二）擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式。
按引导语核对前两项的归属
-/
def check_baf467034e26_27 : Rule :=
  ⟨"用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为", .member, "擅自在室内供热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式"⟩
theorem rule_baf467034e26_27 (e : Evidence) (i : Position) :
    review check_baf467034e26_27 e i = .listed ↔
    e.applies check_baf467034e26_27 i (words check_baf467034e26_27 i) = .yes ∧
    e.fact check_baf467034e26_27 i (words check_baf467034e26_27 i) = .yes :=
  positive_iff check_baf467034e26_27 e i
example : tests check_baf467034e26_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第五十二条（节选）　本条例下列用语的含义：（一）供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为。（二）供热企业，是指从事供热生产经营的单位，包括拥有热源并直接向用户供热的单位以及外购热源向用户转供热的单位。
按引导语核对前两项的归属
-/
def check_baf467034e26_52 : Rule :=
  ⟨"本条例下列用语的含义", .member, "供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为", "供热企业，是指从事供热生产经营的单位，包括拥有热源并直接向用户供热的单位以及外购热源向用户转供热的单位"⟩
theorem rule_baf467034e26_52 (e : Evidence) (i : Position) :
    review check_baf467034e26_52 e i = .listed ↔
    e.applies check_baf467034e26_52 i (words check_baf467034e26_52 i) = .yes ∧
    e.fact check_baf467034e26_52 i (words check_baf467034e26_52 i) = .yes :=
  positive_iff check_baf467034e26_52 e i
example : tests check_baf467034e26_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第九条（节选）　爱护公共环境，自觉遵守下列规定：（一）保护泰山、徂徕山等山体；（二）爱护花草树木和城市绿地，不在公共绿地、草坪等种植蔬菜、粮食、水果等作物；
按引导语核对前两项的归属
-/
def check_b547e52de0d2_9 : Rule :=
  ⟨"爱护公共环境，自觉遵守下列规定", .member, "保护泰山、徂徕山等山体", "爱护花草树木和城市绿地，不在公共绿地、草坪等种植蔬菜、粮食、水果等作物"⟩
theorem rule_b547e52de0d2_9 (e : Evidence) (i : Position) :
    review check_b547e52de0d2_9 e i = .listed ↔
    e.applies check_b547e52de0d2_9 i (words check_b547e52de0d2_9 i) = .yes ∧
    e.fact check_b547e52de0d2_9 i (words check_b547e52de0d2_9 i) = .yes :=
  positive_iff check_b547e52de0d2_9 e i
example : tests check_b547e52de0d2_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第十条（节选）　遵守公共秩序，自觉遵守下列规定：（一）公共场所着装得体整洁，言行举止文明，不大声喧哗，不使用低俗语言；（二）购买商品、等候服务、使用电梯等按序排队、依次进行，礼让老年人、未成年人、残疾人和孕妇等特殊群体；
按引导语核对前两项的归属
-/
def check_b547e52de0d2_10 : Rule :=
  ⟨"遵守公共秩序，自觉遵守下列规定", .member, "公共场所着装得体整洁，言行举止文明，不大声喧哗，不使用低俗语言", "购买商品、等候服务、使用电梯等按序排队、依次进行，礼让老年人、未成年人、残疾人和孕妇等特殊群体"⟩
theorem rule_b547e52de0d2_10 (e : Evidence) (i : Position) :
    review check_b547e52de0d2_10 e i = .listed ↔
    e.applies check_b547e52de0d2_10 i (words check_b547e52de0d2_10 i) = .yes ∧
    e.fact check_b547e52de0d2_10 i (words check_b547e52de0d2_10 i) = .yes :=
  positive_iff check_b547e52de0d2_10 e i
example : tests check_b547e52de0d2_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第十一条（节选）　文明驾驶、文明骑行，自觉遵守下列规定：（一）规范使用灯光、喇叭，按交通信号指示灯通行，主动礼让、避让行人，不抢道行驶；（二）通过拥堵、缓行路段，互相礼让、依次通行；
按引导语核对前两项的归属
-/
def check_b547e52de0d2_11 : Rule :=
  ⟨"文明驾驶、文明骑行，自觉遵守下列规定", .member, "规范使用灯光、喇叭，按交通信号指示灯通行，主动礼让、避让行人，不抢道行驶", "通过拥堵、缓行路段，互相礼让、依次通行"⟩
theorem rule_b547e52de0d2_11 (e : Evidence) (i : Position) :
    review check_b547e52de0d2_11 e i = .listed ↔
    e.applies check_b547e52de0d2_11 i (words check_b547e52de0d2_11 i) = .yes ∧
    e.fact check_b547e52de0d2_11 i (words check_b547e52de0d2_11 i) = .yes :=
  positive_iff check_b547e52de0d2_11 e i
example : tests check_b547e52de0d2_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十七条（节选）　各级人民政府和有关部门及其工作人员在新型工业化促进工作中，因缺乏经验、先行先试出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻或者免予追责：（一）符合国家和省确定的改革方向的；（二）未违反法律、法规禁止性规定的；
按引导语核对前两项的归属
-/
def check_54774c10cd03_37 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员在新型工业化促进工作中，因缺乏经验、先行先试出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻或者免予追责", .member, "符合国家和省确定的改革方向的", "未违反法律、法规禁止性规定的"⟩
theorem rule_54774c10cd03_37 (e : Evidence) (i : Position) :
    review check_54774c10cd03_37 e i = .listed ↔
    e.applies check_54774c10cd03_37 i (words check_54774c10cd03_37 i) = .yes ∧
    e.fact check_54774c10cd03_37 i (words check_54774c10cd03_37 i) = .yes :=
  positive_iff check_54774c10cd03_37 e i
example : tests check_54774c10cd03_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十七条（节选）　除属国家和省审批权限外，有下列情形之一的，取用水单位或者个人应当向市人民政府有审批权限的部门提出取水许可申请：（一）在跨县（市、区）边界河流、湖泊、水库取水的；（二）年取地表水一千万至一千五百万立方米、地下水一百万至五百万立方米的；
按引导语核对前两项的归属
-/
def check_f8bb4b746ed3_17 : Rule :=
  ⟨"除属国家和省审批权限外，有下列情形之一的，取用水单位或者个人应当向市人民政府有审批权限的部门提出取水许可申请", .member, "在跨县（市、区）边界河流、湖泊、水库取水的", "年取地表水一千万至一千五百万立方米、地下水一百万至五百万立方米的"⟩
theorem rule_f8bb4b746ed3_17 (e : Evidence) (i : Position) :
    review check_f8bb4b746ed3_17 e i = .listed ↔
    e.applies check_f8bb4b746ed3_17 i (words check_f8bb4b746ed3_17 i) = .yes ∧
    e.fact check_f8bb4b746ed3_17 i (words check_f8bb4b746ed3_17 i) = .yes :=
  positive_iff check_f8bb4b746ed3_17 e i
example : tests check_f8bb4b746ed3_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十四条（节选）　市、县（市、区）人民政府应当制定并组织实施汶阳田耕地质量提升计划，因地制宜采取以下措施提高汶阳田耕地质量：（一）实行轮作等用地养地相结合的种植制度；（二）推广深松等保护性耕作技术，推广适宜的农业机械；
按引导语核对前两项义务
-/
def check_cc68abffa4dd_14 : Rule :=
  ⟨"市、县（市、区）人民政府应当制定并组织实施汶阳田耕地质量提升计划，因地制宜采取以下措施提高汶阳田耕地质量", .must, "实行轮作等用地养地相结合的种植制度", "推广深松等保护性耕作技术，推广适宜的农业机械"⟩
theorem rule_cc68abffa4dd_14 (e : Evidence) (i : Position) :
    review check_cc68abffa4dd_14 e i = .fulfilled ↔
    e.applies check_cc68abffa4dd_14 i (words check_cc68abffa4dd_14 i) = .yes ∧
    e.fact check_cc68abffa4dd_14 i (words check_cc68abffa4dd_14 i) = .yes :=
  positive_iff check_cc68abffa4dd_14 e i
example : tests check_cc68abffa4dd_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十七条（节选）　本条例下列用语的含义：（一）生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物；（二）生活垃圾分类管理活动，是指生活垃圾的源头减量、资源化利用和分类投放、分类收集、分类运输、分类处理等活动；
按引导语核对前两项的归属
-/
def check_0b36fc171dda_47 : Rule :=
  ⟨"本条例下列用语的含义", .member, "生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物", "生活垃圾分类管理活动，是指生活垃圾的源头减量、资源化利用和分类投放、分类收集、分类运输、分类处理等活动"⟩
theorem rule_0b36fc171dda_47 (e : Evidence) (i : Position) :
    review check_0b36fc171dda_47 e i = .listed ↔
    e.applies check_0b36fc171dda_47 i (words check_0b36fc171dda_47 i) = .yes ∧
    e.fact check_0b36fc171dda_47 i (words check_0b36fc171dda_47 i) = .yes :=
  positive_iff check_0b36fc171dda_47 e i
example : tests check_0b36fc171dda_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
