import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十二条（节选）　市人民代表大会会议，应当充分发扬民主，代表应当认真行使自己的权利。
义务和义务分句分别核对
-/
def check_f5f90def05f0_52 : Rule :=
  ⟨⟨"市人民代表大会会议，", .duty, "充分发扬民主"⟩, ⟨"代表", .duty, "认真行使自己的权利"⟩⟩
theorem rule_f5f90def05f0_52 (a b : Evidence) :
    verified check_f5f90def05f0_52.first a (review check_f5f90def05f0_52 a b).1 ∧
    verified check_f5f90def05f0_52.second b (review check_f5f90def05f0_52 a b).2 :=
  verified_pair check_f5f90def05f0_52 a b
example : tests check_f5f90def05f0_52 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第九条（节选）　职工有权要求所在单位为其按时足额缴存住房公积金，有权查询与本人有关的住房公积金的缴存、提取情况。
权利和权利分句分别核对
-/
def check_47b0e6591889_9 : Rule :=
  ⟨⟨"职工", .right, "要求所在单位为其按时足额缴存住房公积金"⟩, ⟨"", .right, "查询与本人有关的住房公积金的缴存、提取情况"⟩⟩
theorem rule_47b0e6591889_9 (a b : Evidence) :
    verified check_47b0e6591889_9.first a (review check_47b0e6591889_9 a b).1 ∧
    verified check_47b0e6591889_9.second b (review check_47b0e6591889_9 a b).2 :=
  verified_pair check_47b0e6591889_9 a b
example : tests check_47b0e6591889_9 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十一条（节选）　（四）按本款第一项、第二项、第三项规定计算出被征收人应得产权调换房屋的面积后，被征收人可以选择大于且最接近该面积的设计户型（即就近上靠），也可以选择小于该面积的户型。
选项和选项分句分别核对
-/
def check_8504fb5c92d5_31 : Rule :=
  ⟨⟨"（四）按本款第一项、第二项、第三项规定计算出被征收人应得产权调换房屋的面积后，被征收人", .option, "选择大于且最接近该面积的设计户型（即就近上靠）"⟩, ⟨"也", .option, "选择小于该面积的户型"⟩⟩
theorem rule_8504fb5c92d5_31 (a b : Evidence) :
    verified check_8504fb5c92d5_31.first a (review check_8504fb5c92d5_31 a b).1 ∧
    verified check_8504fb5c92d5_31.second b (review check_8504fb5c92d5_31 a b).2 :=
  verified_pair check_8504fb5c92d5_31 a b
example : tests check_8504fb5c92d5_31 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十三条（节选）　客运出租汽车经营者、从业人员应当遵守法律、法规，不得利用客运出租汽车扰乱社会秩序，妨碍客运出租汽车的正常经营活动。
义务和禁令分句分别核对
-/
def check_0c7313950453_23 : Rule :=
  ⟨⟨"客运出租汽车经营者、从业人员", .duty, "遵守法律、法规"⟩, ⟨"", .ban, "利用客运出租汽车扰乱社会秩序，妨碍客运出租汽车的正常经营活动"⟩⟩
theorem rule_0c7313950453_23 (a b : Evidence) :
    verified check_0c7313950453_23.first a (review check_0c7313950453_23 a b).1 ∧
    verified check_0c7313950453_23.second b (review check_0c7313950453_23 a b).2 :=
  verified_pair check_0c7313950453_23 a b
example : tests check_0c7313950453_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十五条（节选）　埋设地下管线等施工符合非开挖条件的应当采取非开挖技术；能够结合其他正在或者将要开展的施工活动的，应当合并施工。
义务和义务分句分别核对
-/
def check_0ecadfda04d0_25 : Rule :=
  ⟨⟨"埋设地下管线等施工符合非开挖条件的", .duty, "采取非开挖技术"⟩, ⟨"能够结合其他正在或者将要开展的施工活动的，", .duty, "合并施工"⟩⟩
theorem rule_0ecadfda04d0_25 (a b : Evidence) :
    verified check_0ecadfda04d0_25.first a (review check_0ecadfda04d0_25 a b).1 ∧
    verified check_0ecadfda04d0_25.second b (review check_0ecadfda04d0_25 a b).2 :=
  verified_pair check_0ecadfda04d0_25 a b
example : tests check_0ecadfda04d0_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十六条（节选）　科协可以派出代表对所属基层组织所在单位侵犯科学技术工作者合法权益的问题进行调查，有关单位应当予以协助。
选项和义务分句分别核对
-/
def check_5f03ad9ae78d_16 : Rule :=
  ⟨⟨"科协", .option, "派出代表对所属基层组织所在单位侵犯科学技术工作者合法权益的问题进行调查"⟩, ⟨"有关单位", .duty, "予以协助"⟩⟩
theorem rule_5f03ad9ae78d_16 (a b : Evidence) :
    verified check_5f03ad9ae78d_16.first a (review check_5f03ad9ae78d_16 a b).1 ∧
    verified check_5f03ad9ae78d_16.second b (review check_5f03ad9ae78d_16 a b).2 :=
  verified_pair check_5f03ad9ae78d_16 a b
example : tests check_5f03ad9ae78d_16 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
