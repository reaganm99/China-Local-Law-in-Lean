import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三十二条（节选）　禁止非法砍伐卫河沿岸的天然林、水土保持林、水源涵养林。
直接禁止行为
-/
def check_47cf90c40795_32 : Rule := ⟨.direct, "", "", "非法砍伐卫河沿岸的天然林、水土保持林、水源涵养林"⟩
theorem rule_47cf90c40795_32 (e : Evidence) :
    review check_47cf90c40795_32 e = .conflict ↔ conflictFacts check_47cf90c40795_32 e :=
  conflict_iff check_47cf90c40795_32 e
example : tests check_47cf90c40795_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十四条（节选）　禁止在河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
直接禁止行为
-/
def check_47cf90c40795_44 : Rule := ⟨.direct, "", "", "在河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_47cf90c40795_44 (e : Evidence) :
    review check_47cf90c40795_44 e = .conflict ↔ conflictFacts check_47cf90c40795_44 e :=
  conflict_iff check_47cf90c40795_44 e
example : tests check_47cf90c40795_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十五条（节选）　不得新开垦荒地、新建生产堤和漫水桥。
直接禁止行为
-/
def check_47cf90c40795_45 : Rule := ⟨.direct, "", "", "新开垦荒地、新建生产堤和漫水桥"⟩
theorem rule_47cf90c40795_45 (e : Evidence) :
    review check_47cf90c40795_45 e = .conflict ↔ conflictFacts check_47cf90c40795_45 e :=
  conflict_iff check_47cf90c40795_45 e
example : tests check_47cf90c40795_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第二十七条（节选）　禁止擅自砍伐、移植城市树木。
擅自行为限制
-/
def check_8fc54c951ed8_27 : Rule := ⟨.unilateral, "", "擅自", "砍伐、移植城市树木"⟩
theorem rule_8fc54c951ed8_27 (e : Evidence) :
    review check_8fc54c951ed8_27 e = .conflict ↔ conflictFacts check_8fc54c951ed8_27 e :=
  conflict_iff check_8fc54c951ed8_27 e
example : tests check_8fc54c951ed8_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十条（节选）　禁止无排污许可证或者违反排污许可证的规定排放大气污染物。
直接禁止行为
-/
def check_69e1f0ff1adc_10 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可证的规定排放大气污染物"⟩
theorem rule_69e1f0ff1adc_10 (e : Evidence) :
    review check_69e1f0ff1adc_10 e = .conflict ↔ conflictFacts check_69e1f0ff1adc_10 e :=
  conflict_iff check_69e1f0ff1adc_10 e
example : tests check_69e1f0ff1adc_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十条（节选）　禁止生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_69e1f0ff1adc_30 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_69e1f0ff1adc_30 (e : Evidence) :
    review check_69e1f0ff1adc_30 e = .conflict ↔ conflictFacts check_69e1f0ff1adc_30 e :=
  conflict_iff check_69e1f0ff1adc_30 e
example : tests check_69e1f0ff1adc_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十三条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_69e1f0ff1adc_33 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_69e1f0ff1adc_33 (e : Evidence) :
    review check_69e1f0ff1adc_33 e = .conflict ↔ conflictFacts check_69e1f0ff1adc_33 e :=
  conflict_iff check_69e1f0ff1adc_33 e
example : tests check_69e1f0ff1adc_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第十四条（节选）　小型生产经营场所不得违规使用夹芯材料为易燃、可燃的彩钢板作为建筑材料。
直接禁止行为
-/
def check_ed58b16a7439_14 : Rule := ⟨.direct, "小型生产经营场所", "", "违规使用夹芯材料为易燃、可燃的彩钢板作为建筑材料"⟩
theorem rule_ed58b16a7439_14 (e : Evidence) :
    review check_ed58b16a7439_14 e = .conflict ↔ conflictFacts check_ed58b16a7439_14 e :=
  conflict_iff check_ed58b16a7439_14 e
example : tests check_ed58b16a7439_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十一条（节选）　不得将政务数据用于与履行职责无关的活动或者随意更改、编造政务数据。
直接禁止行为
-/
def check_d835a1b409e5_11 : Rule := ⟨.direct, "", "", "将政务数据用于与履行职责无关的活动或者随意更改、编造政务数据"⟩
theorem rule_d835a1b409e5_11 (e : Evidence) :
    review check_d835a1b409e5_11 e = .conflict ↔ conflictFacts check_d835a1b409e5_11 e :=
  conflict_iff check_d835a1b409e5_11 e
example : tests check_d835a1b409e5_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十二条（节选）　无法律、法规依据的不得限定申请人办理渠道。
直接禁止行为
-/
def check_d835a1b409e5_22 : Rule := ⟨.direct, "无法律、法规依据的", "", "限定申请人办理渠道"⟩
theorem rule_d835a1b409e5_22 (e : Evidence) :
    review check_d835a1b409e5_22 e = .conflict ↔ conflictFacts check_d835a1b409e5_22 e :=
  conflict_iff check_d835a1b409e5_22 e
example : tests check_d835a1b409e5_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十五条（节选）　在红旗渠建设控制地带内进行建设工程，不得破坏红旗渠的历史风貌；
直接禁止行为
-/
def check_b7491f1d1ecf_15 : Rule := ⟨.direct, "在红旗渠建设控制地带内进行建设工程，", "", "破坏红旗渠的历史风貌"⟩
theorem rule_b7491f1d1ecf_15 (e : Evidence) :
    review check_b7491f1d1ecf_15 e = .conflict ↔ conflictFacts check_b7491f1d1ecf_15 e :=
  conflict_iff check_b7491f1d1ecf_15 e
example : tests check_b7491f1d1ecf_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第九条（节选）　在城乡燃气管网规划范围内不得建设瓶组气化站；
直接禁止行为
-/
def check_d80167cab51c_9 : Rule := ⟨.direct, "在城乡燃气管网规划范围内", "", "建设瓶组气化站"⟩
theorem rule_d80167cab51c_9 (e : Evidence) :
    review check_d80167cab51c_9 e = .conflict ↔ conflictFacts check_d80167cab51c_9 e :=
  conflict_iff check_d80167cab51c_9 e
example : tests check_d80167cab51c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
