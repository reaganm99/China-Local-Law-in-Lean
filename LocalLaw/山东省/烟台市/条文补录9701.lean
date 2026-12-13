import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第二十四条（节选）　公共停车场的经营者或者管理者应当按照住房城乡建设部门的要求开放数据接口，实时向全市智慧停车管理平台提供停车数据信息。
应为事项正反记录核对
-/
def check_1bd7a1e7e2e0_24 : Rule :=
  ⟨"公共停车场的经营者或者管理者", .duty, "按照住房城乡建设部门的要求开放数据接口，实时向全市智慧停车管理平台提供停车数据信息"⟩
theorem rule_1bd7a1e7e2e0_24 (e : Evidence) :
    (review check_1bd7a1e7e2e0_24 e = present check_1bd7a1e7e2e0_24.mode ↔ eligible check_1bd7a1e7e2e0_24 e ∧
      e.confirms check_1bd7a1e7e2e0_24.conduct = .yes ∧ e.refutes check_1bd7a1e7e2e0_24.conduct = .no) ∧
    (review check_1bd7a1e7e2e0_24 e = absent check_1bd7a1e7e2e0_24.mode ↔ eligible check_1bd7a1e7e2e0_24 e ∧
      e.confirms check_1bd7a1e7e2e0_24.conduct = .no ∧ e.refutes check_1bd7a1e7e2e0_24.conduct = .yes) ∧
    (review check_1bd7a1e7e2e0_24 e = .conflict ↔ eligible check_1bd7a1e7e2e0_24 e ∧
      e.confirms check_1bd7a1e7e2e0_24.conduct = .yes ∧ e.refutes check_1bd7a1e7e2e0_24.conduct = .yes) :=
  outcomes check_1bd7a1e7e2e0_24 e
example : tests check_1bd7a1e7e2e0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第十九条（节选）　养犬人携犬乘坐出租车的，应当征得出租车驾驶员同意，并为犬只佩戴嘴罩或者装入犬袋、犬笼。
应为事项正反记录核对
-/
def check_65ac9a69cffc_19 : Rule :=
  ⟨"养犬人携犬乘坐出租车的，", .duty, "征得出租车驾驶员同意，并为犬只佩戴嘴罩或者装入犬袋、犬笼"⟩
theorem rule_65ac9a69cffc_19 (e : Evidence) :
    (review check_65ac9a69cffc_19 e = present check_65ac9a69cffc_19.mode ↔ eligible check_65ac9a69cffc_19 e ∧
      e.confirms check_65ac9a69cffc_19.conduct = .yes ∧ e.refutes check_65ac9a69cffc_19.conduct = .no) ∧
    (review check_65ac9a69cffc_19 e = absent check_65ac9a69cffc_19.mode ↔ eligible check_65ac9a69cffc_19 e ∧
      e.confirms check_65ac9a69cffc_19.conduct = .no ∧ e.refutes check_65ac9a69cffc_19.conduct = .yes) ∧
    (review check_65ac9a69cffc_19 e = .conflict ↔ eligible check_65ac9a69cffc_19 e ∧
      e.confirms check_65ac9a69cffc_19.conduct = .yes ∧ e.refutes check_65ac9a69cffc_19.conduct = .yes) :=
  outcomes check_65ac9a69cffc_19 e
example : tests check_65ac9a69cffc_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十九条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_77fa3048e858_59 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_77fa3048e858_59 (e : Evidence) :
    (review check_77fa3048e858_59 e = present check_77fa3048e858_59.mode ↔ eligible check_77fa3048e858_59 e ∧
      e.confirms check_77fa3048e858_59.conduct = .yes ∧ e.refutes check_77fa3048e858_59.conduct = .no) ∧
    (review check_77fa3048e858_59 e = absent check_77fa3048e858_59.mode ↔ eligible check_77fa3048e858_59 e ∧
      e.confirms check_77fa3048e858_59.conduct = .no ∧ e.refutes check_77fa3048e858_59.conduct = .yes) ∧
    (review check_77fa3048e858_59 e = .conflict ↔ eligible check_77fa3048e858_59 e ∧
      e.confirms check_77fa3048e858_59.conduct = .yes ∧ e.refutes check_77fa3048e858_59.conduct = .yes) :=
  outcomes check_77fa3048e858_59 e
example : tests check_77fa3048e858_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第十二条（节选）　海岸带保护与利用规划应当将海岸带分为严格保护区、限制开发区和优化利用区，实行分类保护，分别确定功能定位、发展方向和管控要求。
应为事项正反记录核对
-/
def check_3b89890049c7_12 : Rule :=
  ⟨"海岸带保护与利用规划", .duty, "将海岸带分为严格保护区、限制开发区和优化利用区，实行分类保护，分别确定功能定位、发展方向和管控要求"⟩
theorem rule_3b89890049c7_12 (e : Evidence) :
    (review check_3b89890049c7_12 e = present check_3b89890049c7_12.mode ↔ eligible check_3b89890049c7_12 e ∧
      e.confirms check_3b89890049c7_12.conduct = .yes ∧ e.refutes check_3b89890049c7_12.conduct = .no) ∧
    (review check_3b89890049c7_12 e = absent check_3b89890049c7_12.mode ↔ eligible check_3b89890049c7_12 e ∧
      e.confirms check_3b89890049c7_12.conduct = .no ∧ e.refutes check_3b89890049c7_12.conduct = .yes) ∧
    (review check_3b89890049c7_12 e = .conflict ↔ eligible check_3b89890049c7_12 e ∧
      e.confirms check_3b89890049c7_12.conduct = .yes ∧ e.refutes check_3b89890049c7_12.conduct = .yes) :=
  outcomes check_3b89890049c7_12 e
example : tests check_3b89890049c7_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第十八条（节选）　围填海活动应当执行法律、法规和国家有关规定。
应为事项正反记录核对
-/
def check_3b89890049c7_18 : Rule :=
  ⟨"围填海活动", .duty, "执行法律、法规和国家有关规定"⟩
theorem rule_3b89890049c7_18 (e : Evidence) :
    (review check_3b89890049c7_18 e = present check_3b89890049c7_18.mode ↔ eligible check_3b89890049c7_18 e ∧
      e.confirms check_3b89890049c7_18.conduct = .yes ∧ e.refutes check_3b89890049c7_18.conduct = .no) ∧
    (review check_3b89890049c7_18 e = absent check_3b89890049c7_18.mode ↔ eligible check_3b89890049c7_18 e ∧
      e.confirms check_3b89890049c7_18.conduct = .no ∧ e.refutes check_3b89890049c7_18.conduct = .yes) ∧
    (review check_3b89890049c7_18 e = .conflict ↔ eligible check_3b89890049c7_18 e ∧
      e.confirms check_3b89890049c7_18.conduct = .yes ∧ e.refutes check_3b89890049c7_18.conduct = .yes) :=
  outcomes check_3b89890049c7_18 e
example : tests check_3b89890049c7_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十六条（节选）　建设项目中的海绵城市设施应当与建设项目主体工程同步设计、同步施工、同步验收交付使用。
应为事项正反记录核对
-/
def check_dc5d019adc77_16 : Rule :=
  ⟨"建设项目中的海绵城市设施", .duty, "与建设项目主体工程同步设计、同步施工、同步验收交付使用"⟩
theorem rule_dc5d019adc77_16 (e : Evidence) :
    (review check_dc5d019adc77_16 e = present check_dc5d019adc77_16.mode ↔ eligible check_dc5d019adc77_16 e ∧
      e.confirms check_dc5d019adc77_16.conduct = .yes ∧ e.refutes check_dc5d019adc77_16.conduct = .no) ∧
    (review check_dc5d019adc77_16 e = absent check_dc5d019adc77_16.mode ↔ eligible check_dc5d019adc77_16 e ∧
      e.confirms check_dc5d019adc77_16.conduct = .no ∧ e.refutes check_dc5d019adc77_16.conduct = .yes) ∧
    (review check_dc5d019adc77_16 e = .conflict ↔ eligible check_dc5d019adc77_16 e ∧
      e.confirms check_dc5d019adc77_16.conduct = .yes ∧ e.refutes check_dc5d019adc77_16.conduct = .yes) :=
  outcomes check_dc5d019adc77_16 e
example : tests check_dc5d019adc77_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十一条（节选）　芝罘岛的建设应当对土地资源、水资源以及能源状况进行调查评估，依法进行生态环境影响评价。
应为事项正反记录核对
-/
def check_80597f13aeed_11 : Rule :=
  ⟨"芝罘岛的建设", .duty, "对土地资源、水资源以及能源状况进行调查评估，依法进行生态环境影响评价"⟩
theorem rule_80597f13aeed_11 (e : Evidence) :
    (review check_80597f13aeed_11 e = present check_80597f13aeed_11.mode ↔ eligible check_80597f13aeed_11 e ∧
      e.confirms check_80597f13aeed_11.conduct = .yes ∧ e.refutes check_80597f13aeed_11.conduct = .no) ∧
    (review check_80597f13aeed_11 e = absent check_80597f13aeed_11.mode ↔ eligible check_80597f13aeed_11 e ∧
      e.confirms check_80597f13aeed_11.conduct = .no ∧ e.refutes check_80597f13aeed_11.conduct = .yes) ∧
    (review check_80597f13aeed_11 e = .conflict ↔ eligible check_80597f13aeed_11 e ∧
      e.confirms check_80597f13aeed_11.conduct = .yes ∧ e.refutes check_80597f13aeed_11.conduct = .yes) :=
  outcomes check_80597f13aeed_11 e
example : tests check_80597f13aeed_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
