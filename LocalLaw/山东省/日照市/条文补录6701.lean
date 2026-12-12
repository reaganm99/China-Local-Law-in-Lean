import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十九条（节选）　综合公园入口处等显著位置应当设置游园示意图、公园简介、游园须知、服务指南、禁止行为警示牌，
同一记录办理事项核对
-/
def check_d3134a3c0314_39 : Rule :=
  ⟨"综合公园入口处等显著位置应当", false, .actSetUp, "游园示意图、公园简介、游园须知、服务指南、禁止行为警示牌"⟩
theorem rule_d3134a3c0314_39 (e : Evidence) :
    review check_d3134a3c0314_39 e = .matched ↔ backed check_d3134a3c0314_39 e :=
  matched_iff check_d3134a3c0314_39 e
example : tests check_d3134a3c0314_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第三十条（节选）　专门委员会审议地方性法规案时，应当召开专门委员会全体会议审议，
同一记录办理事项核对
-/
def check_7c2358d84109_30 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "专门委员会全体会议审议"⟩
theorem rule_7c2358d84109_30 (e : Evidence) :
    review check_7c2358d84109_30 e = .matched ↔ backed check_7c2358d84109_30 e :=
  matched_iff check_7c2358d84109_30 e
example : tests check_7c2358d84109_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十四条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_7c2358d84109_54 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_7c2358d84109_54 (e : Evidence) :
    review check_7c2358d84109_54 e = .matched ↔ backed check_7c2358d84109_54 e :=
  matched_iff check_7c2358d84109_54 e
example : tests check_7c2358d84109_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十七条（节选）　市、县（区）人民政府应当制定文物的具体保护措施，
同一记录办理事项核对
-/
def check_02008b6a3c1d_17 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actMake, "文物的具体保护措施"⟩
theorem rule_02008b6a3c1d_17 (e : Evidence) :
    review check_02008b6a3c1d_17 e = .matched ↔ backed check_02008b6a3c1d_17 e :=
  matched_iff check_02008b6a3c1d_17 e
example : tests check_02008b6a3c1d_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十八条（节选）　市、县（区）人民政府应当制定扶持政策，
同一记录办理事项核对
-/
def check_02008b6a3c1d_28 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actMake, "扶持政策"⟩
theorem rule_02008b6a3c1d_28 (e : Evidence) :
    review check_02008b6a3c1d_28 e = .matched ↔ backed check_02008b6a3c1d_28 e :=
  matched_iff check_02008b6a3c1d_28 e
example : tests check_02008b6a3c1d_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三条（节选）　日照绿茶保护管理工作应当遵循生态优先、绿色发展，
同一记录办理事项核对
-/
def check_c8919a5c769c_3 : Rule :=
  ⟨"日照绿茶保护管理工作应当", false, .actFollow, "生态优先、绿色发展"⟩
theorem rule_c8919a5c769c_3 (e : Evidence) :
    review check_c8919a5c769c_3 e = .matched ↔ backed check_c8919a5c769c_3 e :=
  matched_iff check_c8919a5c769c_3 e
example : tests check_c8919a5c769c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第九条（节选）　任何单位和个人都应当遵守海岸带保护法律、法规，
同一记录办理事项核对
-/
def check_12cac828da32_9 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "海岸带保护法律、法规"⟩
theorem rule_12cac828da32_9 (e : Evidence) :
    review check_12cac828da32_9 e = .matched ↔ backed check_12cac828da32_9 e :=
  matched_iff check_12cac828da32_9 e
example : tests check_12cac828da32_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十二条（节选）　广播、电视、报刊、互联网等媒体应当开展生活垃圾分类公益宣传，
同一记录办理事项核对
-/
def check_39147acbc030_32 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "生活垃圾分类公益宣传"⟩
theorem rule_39147acbc030_32 (e : Evidence) :
    review check_39147acbc030_32 e = .matched ↔ backed check_39147acbc030_32 e :=
  matched_iff check_39147acbc030_32 e
example : tests check_39147acbc030_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十三条（节选）　阳光海岸范围内产生生活垃圾的单位、家庭和个人应当履行生活垃圾源头减量和分类投放义务，
同一记录办理事项核对
-/
def check_1fb9812f3fb9_23 : Rule :=
  ⟨"阳光海岸范围内产生生活垃圾的单位、家庭和个人应当", false, .actFulfill, "生活垃圾源头减量和分类投放义务"⟩
theorem rule_1fb9812f3fb9_23 (e : Evidence) :
    review check_1fb9812f3fb9_23 e = .matched ↔ backed check_1fb9812f3fb9_23 e :=
  matched_iff check_1fb9812f3fb9_23 e
example : tests check_1fb9812f3fb9_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
