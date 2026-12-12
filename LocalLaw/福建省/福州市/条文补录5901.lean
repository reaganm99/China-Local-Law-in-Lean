import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第四条（节选）　住宅专项维修资金管理实行业主交存、专户存储、专款专用、业主决策、政府监督的原则。
多项原则分项复核
-/
def check_a7b399073dfb_4 : Rule :=
  ⟨"住宅专项维修资金管理", "实行", "业主交存", "专户存储", ["专款专用", "业主决策", "政府监督"]⟩
theorem rule_a7b399073dfb_4 (e : Evidence) :
    review check_a7b399073dfb_4 e = .met ↔ confirmed check_a7b399073dfb_4 e :=
  met_iff check_a7b399073dfb_4 e
example : tests check_a7b399073dfb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第四条（节选）　开发利用温泉实行统一规划、统一管理、统一供应、有偿使用的原则。
多项原则分项复核
-/
def check_dd06532b5e90_4 : Rule :=
  ⟨"开发利用温泉", "实行", "统一规划", "统一管理", ["统一供应", "有偿使用"]⟩
theorem rule_dd06532b5e90_4 (e : Evidence) :
    review check_dd06532b5e90_4 e = .met ↔ confirmed check_dd06532b5e90_4 e :=
  met_iff check_dd06532b5e90_4 e
example : tests check_dd06532b5e90_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第四条（节选）　文明行为促进工作应当发挥公民的主体作用，遵循政府主导、社会共治、奖惩并举的原则，
多项原则分项复核
-/
def check_f90cb62a7e56_4 : Rule :=
  ⟨"文明行为促进工作应当发挥公民的主体作用，", "遵循", "政府主导", "社会共治", ["奖惩并举"]⟩
theorem rule_f90cb62a7e56_4 (e : Evidence) :
    review check_f90cb62a7e56_4 e = .met ↔ confirmed check_f90cb62a7e56_4 e :=
  met_iff check_f90cb62a7e56_4 e
example : tests check_f90cb62a7e56_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第三条（节选）　海丝史迹保护应当坚持保护为主、抢救第一、科学规划、合理利用、依法管理的原则，
多项原则分项复核
-/
def check_04200050cec4_3 : Rule :=
  ⟨"海丝史迹保护应当", "坚持", "保护为主", "抢救第一", ["科学规划", "合理利用", "依法管理"]⟩
theorem rule_04200050cec4_3 (e : Evidence) :
    review check_04200050cec4_3 e = .met ↔ confirmed check_04200050cec4_3 e :=
  met_iff check_04200050cec4_3 e
example : tests check_04200050cec4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三条（节选）　消防工作坚持人民至上、生命至上的原则，
并列原则分项复核
-/
def check_31bbeea1599a_3 : Rule :=
  ⟨"消防工作", "坚持", "人民至上", "生命至上", []⟩
theorem rule_31bbeea1599a_3 (e : Evidence) :
    review check_31bbeea1599a_3 e = .met ↔ confirmed check_31bbeea1599a_3 e :=
  met_iff check_31bbeea1599a_3 e
example : tests check_31bbeea1599a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第五条（节选）　各级人民政府应把燃气事业纳入国民经济和社会发展计划，坚持统一规划、合理布局、分级管理、安全第一、方便群众的原则，
多项原则分项复核
-/
def check_101afdfa5aa6_5 : Rule :=
  ⟨"各级人民政府应把燃气事业纳入国民经济和社会发展计划，", "坚持", "统一规划", "合理布局", ["分级管理", "安全第一", "方便群众"]⟩
theorem rule_101afdfa5aa6_5 (e : Evidence) :
    review check_101afdfa5aa6_5 e = .met ↔ confirmed check_101afdfa5aa6_5 e :=
  met_iff check_101afdfa5aa6_5 e
example : tests check_101afdfa5aa6_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第三条（节选）　市人民政府应根据福州市城市总体规划，本着因地制宜、综合治理、讲求实效的原则，
多项原则分项复核
-/
def check_f7de1b83eb1d_3 : Rule :=
  ⟨"市人民政府应根据福州市城市总体规划，", "本着", "因地制宜", "综合治理", ["讲求实效"]⟩
theorem rule_f7de1b83eb1d_3 (e : Evidence) :
    review check_f7de1b83eb1d_3 e = .met ↔ confirmed check_f7de1b83eb1d_3 e :=
  met_iff check_f7de1b83eb1d_3 e
example : tests check_f7de1b83eb1d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第五条（节选）　蔬菜基地建设规划应纳入城市总体规划、土地利用规划和村镇建设规划，按照近郊为主、中远郊并举的原则，
并列原则分项复核
-/
def check_32a5609c54be_5 : Rule :=
  ⟨"蔬菜基地建设规划应纳入城市总体规划、土地利用规划和村镇建设规划，", "按照", "近郊为主", "中远郊并举", []⟩
theorem rule_32a5609c54be_5 (e : Evidence) :
    review check_32a5609c54be_5 e = .met ↔ confirmed check_32a5609c54be_5 e :=
  met_iff check_32a5609c54be_5 e
example : tests check_32a5609c54be_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第七条（节选）　风景名胜区管理必须贯彻可持续发展战略，对风景名胜资源应当坚持严格保护、统一管理、合理开发、永续利用的原则。
多项原则分项复核
-/
def check_f0449ff03fe0_7 : Rule :=
  ⟨"风景名胜区管理必须贯彻可持续发展战略，对风景名胜资源应当", "坚持", "严格保护", "统一管理", ["合理开发", "永续利用"]⟩
theorem rule_f0449ff03fe0_7 (e : Evidence) :
    review check_f0449ff03fe0_7 e = .met ↔ confirmed check_f0449ff03fe0_7 e :=
  met_iff check_f0449ff03fe0_7 e
example : tests check_f0449ff03fe0_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
