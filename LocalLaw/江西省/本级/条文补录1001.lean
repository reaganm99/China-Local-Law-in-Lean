import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ecad950d4b36_36 : Rule := ⟨"ecad950d4b36_36", .criminal, "构成犯罪的"⟩
theorem rule_ecad950d4b36_36 (x : Evidence) :
    review check_ecad950d4b36_36 x = .criminal ↔ supported check_ecad950d4b36_36 x :=
  supported_iff check_ecad950d4b36_36 x
example : tests check_ecad950d4b36_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ecad950d4b36_39 : Rule := ⟨"ecad950d4b36_39", .criminal, "构成犯罪的"⟩
theorem rule_ecad950d4b36_39 (x : Evidence) :
    review check_ecad950d4b36_39 x = .criminal ↔ supported check_ecad950d4b36_39 x :=
  supported_iff check_ecad950d4b36_39 x
example : tests check_ecad950d4b36_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0df11f840b3_45 : Rule := ⟨"a0df11f840b3_45", .criminal, "构成犯罪的"⟩
theorem rule_a0df11f840b3_45 (x : Evidence) :
    review check_a0df11f840b3_45 x = .criminal ↔ supported check_a0df11f840b3_45 x :=
  supported_iff check_a0df11f840b3_45 x
example : tests check_a0df11f840b3_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b953d58365b5_61 : Rule := ⟨"b953d58365b5_61", .criminal, "构成犯罪的"⟩
theorem rule_b953d58365b5_61 (x : Evidence) :
    review check_b953d58365b5_61 x = .criminal ↔ supported check_b953d58365b5_61 x :=
  supported_iff check_b953d58365b5_61 x
example : tests check_b953d58365b5_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_764ab554921e_39 : Rule := ⟨"764ab554921e_39", .criminal, "构成犯罪的"⟩
theorem rule_764ab554921e_39 (x : Evidence) :
    review check_764ab554921e_39 x = .criminal ↔ supported check_764ab554921e_39 x :=
  supported_iff check_764ab554921e_39 x
example : tests check_764ab554921e_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第四十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fa737f7272e_41 : Rule := ⟨"4fa737f7272e_41", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_4fa737f7272e_41 (x : Evidence) :
    review check_4fa737f7272e_41 x = .criminal ↔ supported check_4fa737f7272e_41 x :=
  supported_iff check_4fa737f7272e_41 x
example : tests check_4fa737f7272e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第五十六条（节选）　违反本条例的行为，法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c2c209d22cd7_56 : Rule := ⟨"c2c209d22cd7_56", .administrative, "违反本条例的行为，法律、行政法规另有规定的"⟩
theorem rule_c2c209d22cd7_56 (x : Evidence) :
    review check_c2c209d22cd7_56 x = .follow ↔ supported check_c2c209d22cd7_56 x :=
  supported_iff check_c2c209d22cd7_56 x
example : tests check_c2c209d22cd7_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_835ef11d152a_39 : Rule := ⟨"835ef11d152a_39", .criminal, "构成犯罪的"⟩
theorem rule_835ef11d152a_39 (x : Evidence) :
    review check_835ef11d152a_39 x = .criminal ↔ supported check_835ef11d152a_39 x :=
  supported_iff check_835ef11d152a_39 x
example : tests check_835ef11d152a_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_835ef11d152a_40 : Rule := ⟨"835ef11d152a_40", .criminal, "构成犯罪的"⟩
theorem rule_835ef11d152a_40 (x : Evidence) :
    review check_835ef11d152a_40 x = .criminal ↔ supported check_835ef11d152a_40 x :=
  supported_iff check_835ef11d152a_40 x
example : tests check_835ef11d152a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_835ef11d152a_41 : Rule := ⟨"835ef11d152a_41", .criminal, "构成犯罪的"⟩
theorem rule_835ef11d152a_41 (x : Evidence) :
    review check_835ef11d152a_41 x = .criminal ↔ supported check_835ef11d152a_41 x :=
  supported_iff check_835ef11d152a_41 x
example : tests check_835ef11d152a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_0b1dfaaef8bd_20 : Rule := ⟨"0b1dfaaef8bd_20", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_0b1dfaaef8bd_20 (x : Evidence) :
    review check_0b1dfaaef8bd_20 x = .follow ↔ supported check_0b1dfaaef8bd_20 x :=
  supported_iff check_0b1dfaaef8bd_20 x
example : tests check_0b1dfaaef8bd_20 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b1dfaaef8bd_27 : Rule := ⟨"0b1dfaaef8bd_27", .criminal, "构成犯罪的"⟩
theorem rule_0b1dfaaef8bd_27 (x : Evidence) :
    review check_0b1dfaaef8bd_27 x = .criminal ↔ supported check_0b1dfaaef8bd_27 x :=
  supported_iff check_0b1dfaaef8bd_27 x
example : tests check_0b1dfaaef8bd_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b1dfaaef8bd_28 : Rule := ⟨"0b1dfaaef8bd_28", .criminal, "构成犯罪的"⟩
theorem rule_0b1dfaaef8bd_28 (x : Evidence) :
    review check_0b1dfaaef8bd_28 x = .criminal ↔ supported check_0b1dfaaef8bd_28 x :=
  supported_iff check_0b1dfaaef8bd_28 x
example : tests check_0b1dfaaef8bd_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c6fca3bdf23_30 : Rule := ⟨"9c6fca3bdf23_30", .criminal, "构成犯罪的"⟩
theorem rule_9c6fca3bdf23_30 (x : Evidence) :
    review check_9c6fca3bdf23_30 x = .criminal ↔ supported check_9c6fca3bdf23_30 x :=
  supported_iff check_9c6fca3bdf23_30 x
example : tests check_9c6fca3bdf23_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d2f0703a737_24 : Rule := ⟨"5d2f0703a737_24", .criminal, "构成犯罪的"⟩
theorem rule_5d2f0703a737_24 (x : Evidence) :
    review check_5d2f0703a737_24 x = .criminal ↔ supported check_5d2f0703a737_24 x :=
  supported_iff check_5d2f0703a737_24 x
example : tests check_5d2f0703a737_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_496b06ea21d0_34 : Rule := ⟨"496b06ea21d0_34", .criminal, "构成犯罪的"⟩
theorem rule_496b06ea21d0_34 (x : Evidence) :
    review check_496b06ea21d0_34 x = .criminal ↔ supported check_496b06ea21d0_34 x :=
  supported_iff check_496b06ea21d0_34 x
example : tests check_496b06ea21d0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_884a6399b243_10 : Rule := ⟨"884a6399b243_10", .criminal, "构成犯罪的"⟩
theorem rule_884a6399b243_10 (x : Evidence) :
    review check_884a6399b243_10 x = .criminal ↔ supported check_884a6399b243_10 x :=
  supported_iff check_884a6399b243_10 x
example : tests check_884a6399b243_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a748fcf009d4_10 : Rule := ⟨"a748fcf009d4_10", .criminal, "构成犯罪的"⟩
theorem rule_a748fcf009d4_10 (x : Evidence) :
    review check_a748fcf009d4_10 x = .criminal ↔ supported check_a748fcf009d4_10 x :=
  supported_iff check_a748fcf009d4_10 x
example : tests check_a748fcf009d4_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a748fcf009d4_12 : Rule := ⟨"a748fcf009d4_12", .criminal, "构成犯罪的"⟩
theorem rule_a748fcf009d4_12 (x : Evidence) :
    review check_a748fcf009d4_12 x = .criminal ↔ supported check_a748fcf009d4_12 x :=
  supported_iff check_a748fcf009d4_12 x
example : tests check_a748fcf009d4_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a748fcf009d4_14 : Rule := ⟨"a748fcf009d4_14", .criminal, "构成犯罪的"⟩
theorem rule_a748fcf009d4_14 (x : Evidence) :
    review check_a748fcf009d4_14 x = .criminal ↔ supported check_a748fcf009d4_14 x :=
  supported_iff check_a748fcf009d4_14 x
example : tests check_a748fcf009d4_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8654a3aeaf9c_45 : Rule := ⟨"8654a3aeaf9c_45", .criminal, "构成犯罪的"⟩
theorem rule_8654a3aeaf9c_45 (x : Evidence) :
    review check_8654a3aeaf9c_45 x = .criminal ↔ supported check_8654a3aeaf9c_45 x :=
  supported_iff check_8654a3aeaf9c_45 x
example : tests check_8654a3aeaf9c_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_831da815302e_70 : Rule := ⟨"831da815302e_70", .criminal, "构成犯罪的"⟩
theorem rule_831da815302e_70 (x : Evidence) :
    review check_831da815302e_70 x = .criminal ↔ supported check_831da815302e_70 x :=
  supported_iff check_831da815302e_70 x
example : tests check_831da815302e_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2edd1c806f3_32 : Rule := ⟨"e2edd1c806f3_32", .criminal, "构成犯罪的"⟩
theorem rule_e2edd1c806f3_32 (x : Evidence) :
    review check_e2edd1c806f3_32 x = .criminal ↔ supported check_e2edd1c806f3_32 x :=
  supported_iff check_e2edd1c806f3_32 x
example : tests check_e2edd1c806f3_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da1a1e9ed21e_54 : Rule := ⟨"da1a1e9ed21e_54", .criminal, "构成犯罪的"⟩
theorem rule_da1a1e9ed21e_54 (x : Evidence) :
    review check_da1a1e9ed21e_54 x = .criminal ↔ supported check_da1a1e9ed21e_54 x :=
  supported_iff check_da1a1e9ed21e_54 x
example : tests check_da1a1e9ed21e_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第五十九条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9daca2d18a89_59 : Rule := ⟨"9daca2d18a89_59", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_9daca2d18a89_59 (x : Evidence) :
    review check_9daca2d18a89_59 x = .criminal ↔ supported check_9daca2d18a89_59 x :=
  supported_iff check_9daca2d18a89_59 x
example : tests check_9daca2d18a89_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56059db365a8_28 : Rule := ⟨"56059db365a8_28", .criminal, "构成犯罪的"⟩
theorem rule_56059db365a8_28 (x : Evidence) :
    review check_56059db365a8_28 x = .criminal ↔ supported check_56059db365a8_28 x :=
  supported_iff check_56059db365a8_28 x
example : tests check_56059db365a8_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56059db365a8_30 : Rule := ⟨"56059db365a8_30", .criminal, "构成犯罪的"⟩
theorem rule_56059db365a8_30 (x : Evidence) :
    review check_56059db365a8_30 x = .criminal ↔ supported check_56059db365a8_30 x :=
  supported_iff check_56059db365a8_30 x
example : tests check_56059db365a8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56059db365a8_32 : Rule := ⟨"56059db365a8_32", .criminal, "构成犯罪的"⟩
theorem rule_56059db365a8_32 (x : Evidence) :
    review check_56059db365a8_32 x = .criminal ↔ supported check_56059db365a8_32 x :=
  supported_iff check_56059db365a8_32 x
example : tests check_56059db365a8_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_246ea1019564_53 : Rule := ⟨"246ea1019564_53", .criminal, "构成犯罪的"⟩
theorem rule_246ea1019564_53 (x : Evidence) :
    review check_246ea1019564_53 x = .criminal ↔ supported check_246ea1019564_53 x :=
  supported_iff check_246ea1019564_53 x
example : tests check_246ea1019564_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03cd4416a7de_36 : Rule := ⟨"03cd4416a7de_36", .criminal, "构成犯罪的"⟩
theorem rule_03cd4416a7de_36 (x : Evidence) :
    review check_03cd4416a7de_36 x = .criminal ↔ supported check_03cd4416a7de_36 x :=
  supported_iff check_03cd4416a7de_36 x
example : tests check_03cd4416a7de_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bc161365c4e_58 : Rule := ⟨"6bc161365c4e_58", .criminal, "构成犯罪的"⟩
theorem rule_6bc161365c4e_58 (x : Evidence) :
    review check_6bc161365c4e_58 x = .criminal ↔ supported check_6bc161365c4e_58 x :=
  supported_iff check_6bc161365c4e_58 x
example : tests check_6bc161365c4e_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bc161365c4e_62 : Rule := ⟨"6bc161365c4e_62", .criminal, "构成犯罪的"⟩
theorem rule_6bc161365c4e_62 (x : Evidence) :
    review check_6bc161365c4e_62 x = .criminal ↔ supported check_6bc161365c4e_62 x :=
  supported_iff check_6bc161365c4e_62 x
example : tests check_6bc161365c4e_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_414b86f3c3b1_17 : Rule := ⟨"414b86f3c3b1_17", .criminal, "构成犯罪的"⟩
theorem rule_414b86f3c3b1_17 (x : Evidence) :
    review check_414b86f3c3b1_17 x = .criminal ↔ supported check_414b86f3c3b1_17 x :=
  supported_iff check_414b86f3c3b1_17 x
example : tests check_414b86f3c3b1_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0bce740ef96_32 : Rule := ⟨"d0bce740ef96_32", .criminal, "构成犯罪的"⟩
theorem rule_d0bce740ef96_32 (x : Evidence) :
    review check_d0bce740ef96_32 x = .criminal ↔ supported check_d0bce740ef96_32 x :=
  supported_iff check_d0bce740ef96_32 x
example : tests check_d0bce740ef96_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68b5880eb965_36 : Rule := ⟨"68b5880eb965_36", .criminal, "构成犯罪的"⟩
theorem rule_68b5880eb965_36 (x : Evidence) :
    review check_68b5880eb965_36 x = .criminal ↔ supported check_68b5880eb965_36 x :=
  supported_iff check_68b5880eb965_36 x
example : tests check_68b5880eb965_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_f31bf9506cb9_2 : Rule := ⟨"f31bf9506cb9_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_f31bf9506cb9_2 (x : Evidence) :
    review check_f31bf9506cb9_2 x = .follow ↔ supported check_f31bf9506cb9_2 x :=
  supported_iff check_f31bf9506cb9_2 x
example : tests check_f31bf9506cb9_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规已经有处罚规定的，从其规定；
法律行政法规转致
-/
def check_f31bf9506cb9_53 : Rule := ⟨"f31bf9506cb9_53", .administrative, "违反本条例规定，法律、行政法规已经有处罚规定的"⟩
theorem rule_f31bf9506cb9_53 (x : Evidence) :
    review check_f31bf9506cb9_53 x = .follow ↔ supported check_f31bf9506cb9_53 x :=
  supported_iff check_f31bf9506cb9_53 x
example : tests check_f31bf9506cb9_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第五十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ae6630cecfb_50 : Rule := ⟨"7ae6630cecfb_50", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_7ae6630cecfb_50 (x : Evidence) :
    review check_7ae6630cecfb_50 x = .criminal ↔ supported check_7ae6630cecfb_50 x :=
  supported_iff check_7ae6630cecfb_50 x
example : tests check_7ae6630cecfb_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a05f7f7fd9a_36 : Rule := ⟨"0a05f7f7fd9a_36", .criminal, "构成犯罪的"⟩
theorem rule_0a05f7f7fd9a_36 (x : Evidence) :
    review check_0a05f7f7fd9a_36 x = .criminal ↔ supported check_0a05f7f7fd9a_36 x :=
  supported_iff check_0a05f7f7fd9a_36 x
example : tests check_0a05f7f7fd9a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f8537c30b88_36 : Rule := ⟨"8f8537c30b88_36", .criminal, "构成犯罪的"⟩
theorem rule_8f8537c30b88_36 (x : Evidence) :
    review check_8f8537c30b88_36 x = .criminal ↔ supported check_8f8537c30b88_36 x :=
  supported_iff check_8f8537c30b88_36 x
example : tests check_8f8537c30b88_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17ff11528cde_46 : Rule := ⟨"17ff11528cde_46", .criminal, "构成犯罪的"⟩
theorem rule_17ff11528cde_46 (x : Evidence) :
    review check_17ff11528cde_46 x = .criminal ↔ supported check_17ff11528cde_46 x :=
  supported_iff check_17ff11528cde_46 x
example : tests check_17ff11528cde_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第七十九条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22c0a992b1de_79 : Rule := ⟨"22c0a992b1de_79", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_22c0a992b1de_79 (x : Evidence) :
    review check_22c0a992b1de_79 x = .criminal ↔ supported check_22c0a992b1de_79 x :=
  supported_iff check_22c0a992b1de_79 x
example : tests check_22c0a992b1de_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16bc05201aec_56 : Rule := ⟨"16bc05201aec_56", .criminal, "构成犯罪的"⟩
theorem rule_16bc05201aec_56 (x : Evidence) :
    review check_16bc05201aec_56 x = .criminal ↔ supported check_16bc05201aec_56 x :=
  supported_iff check_16bc05201aec_56 x
example : tests check_16bc05201aec_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16bc05201aec_57 : Rule := ⟨"16bc05201aec_57", .criminal, "构成犯罪的"⟩
theorem rule_16bc05201aec_57 (x : Evidence) :
    review check_16bc05201aec_57 x = .criminal ↔ supported check_16bc05201aec_57 x :=
  supported_iff check_16bc05201aec_57 x
example : tests check_16bc05201aec_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dc590c7f321_55 : Rule := ⟨"3dc590c7f321_55", .criminal, "构成犯罪的"⟩
theorem rule_3dc590c7f321_55 (x : Evidence) :
    review check_3dc590c7f321_55 x = .criminal ↔ supported check_3dc590c7f321_55 x :=
  supported_iff check_3dc590c7f321_55 x
example : tests check_3dc590c7f321_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_313f0374b5f5_42 : Rule := ⟨"313f0374b5f5_42", .criminal, "构成犯罪的"⟩
theorem rule_313f0374b5f5_42 (x : Evidence) :
    review check_313f0374b5f5_42 x = .criminal ↔ supported check_313f0374b5f5_42 x :=
  supported_iff check_313f0374b5f5_42 x
example : tests check_313f0374b5f5_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_313f0374b5f5_43 : Rule := ⟨"313f0374b5f5_43", .criminal, "构成犯罪的"⟩
theorem rule_313f0374b5f5_43 (x : Evidence) :
    review check_313f0374b5f5_43 x = .criminal ↔ supported check_313f0374b5f5_43 x :=
  supported_iff check_313f0374b5f5_43 x
example : tests check_313f0374b5f5_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_306f0468118d_35 : Rule := ⟨"306f0468118d_35", .criminal, "构成犯罪的"⟩
theorem rule_306f0468118d_35 (x : Evidence) :
    review check_306f0468118d_35 x = .criminal ↔ supported check_306f0468118d_35 x :=
  supported_iff check_306f0468118d_35 x
example : tests check_306f0468118d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87477599c5d5_33 : Rule := ⟨"87477599c5d5_33", .criminal, "构成犯罪的"⟩
theorem rule_87477599c5d5_33 (x : Evidence) :
    review check_87477599c5d5_33 x = .criminal ↔ supported check_87477599c5d5_33 x :=
  supported_iff check_87477599c5d5_33 x
example : tests check_87477599c5d5_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_287fae14f6aa_28 : Rule := ⟨"287fae14f6aa_28", .criminal, "构成犯罪的"⟩
theorem rule_287fae14f6aa_28 (x : Evidence) :
    review check_287fae14f6aa_28 x = .criminal ↔ supported check_287fae14f6aa_28 x :=
  supported_iff check_287fae14f6aa_28 x
example : tests check_287fae14f6aa_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十九条（节选）　违反本办法规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd1eb8dfc463_29 : Rule := ⟨"cd1eb8dfc463_29", .criminal, "违反本办法规定，构成犯罪的"⟩
theorem rule_cd1eb8dfc463_29 (x : Evidence) :
    review check_cd1eb8dfc463_29 x = .criminal ↔ supported check_cd1eb8dfc463_29 x :=
  supported_iff check_cd1eb8dfc463_29 x
example : tests check_cd1eb8dfc463_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d0fd4af6e80_47 : Rule := ⟨"3d0fd4af6e80_47", .criminal, "构成犯罪的"⟩
theorem rule_3d0fd4af6e80_47 (x : Evidence) :
    review check_3d0fd4af6e80_47 x = .criminal ↔ supported check_3d0fd4af6e80_47 x :=
  supported_iff check_3d0fd4af6e80_47 x
example : tests check_3d0fd4af6e80_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fac66943432_26 : Rule := ⟨"4fac66943432_26", .criminal, "构成犯罪的"⟩
theorem rule_4fac66943432_26 (x : Evidence) :
    review check_4fac66943432_26 x = .criminal ↔ supported check_4fac66943432_26 x :=
  supported_iff check_4fac66943432_26 x
example : tests check_4fac66943432_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第六十四条（节选）　违反本办法规定，法律、行政法规另有处罚规定的，从其规定。
法律行政法规转致
-/
def check_b7594f51f245_64 : Rule := ⟨"b7594f51f245_64", .administrative, "违反本办法规定，法律、行政法规另有处罚规定的"⟩
theorem rule_b7594f51f245_64 (x : Evidence) :
    review check_b7594f51f245_64 x = .follow ↔ supported check_b7594f51f245_64 x :=
  supported_iff check_b7594f51f245_64 x
example : tests check_b7594f51f245_64 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_653be1cb680f_25 : Rule := ⟨"653be1cb680f_25", .criminal, "构成犯罪的"⟩
theorem rule_653be1cb680f_25 (x : Evidence) :
    review check_653be1cb680f_25 x = .criminal ↔ supported check_653be1cb680f_25 x :=
  supported_iff check_653be1cb680f_25 x
example : tests check_653be1cb680f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_653be1cb680f_29 : Rule := ⟨"653be1cb680f_29", .criminal, "构成犯罪的"⟩
theorem rule_653be1cb680f_29 (x : Evidence) :
    review check_653be1cb680f_29 x = .criminal ↔ supported check_653be1cb680f_29 x :=
  supported_iff check_653be1cb680f_29 x
example : tests check_653be1cb680f_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_930992925cd6_30 : Rule := ⟨"930992925cd6_30", .criminal, "构成犯罪的"⟩
theorem rule_930992925cd6_30 (x : Evidence) :
    review check_930992925cd6_30 x = .criminal ↔ supported check_930992925cd6_30 x :=
  supported_iff check_930992925cd6_30 x
example : tests check_930992925cd6_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_930992925cd6_32 : Rule := ⟨"930992925cd6_32", .criminal, "构成犯罪的"⟩
theorem rule_930992925cd6_32 (x : Evidence) :
    review check_930992925cd6_32 x = .criminal ↔ supported check_930992925cd6_32 x :=
  supported_iff check_930992925cd6_32 x
example : tests check_930992925cd6_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9cd050fb1b9_32 : Rule := ⟨"f9cd050fb1b9_32", .criminal, "构成犯罪的"⟩
theorem rule_f9cd050fb1b9_32 (x : Evidence) :
    review check_f9cd050fb1b9_32 x = .criminal ↔ supported check_f9cd050fb1b9_32 x :=
  supported_iff check_f9cd050fb1b9_32 x
example : tests check_f9cd050fb1b9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9cd050fb1b9_34 : Rule := ⟨"f9cd050fb1b9_34", .criminal, "构成犯罪的"⟩
theorem rule_f9cd050fb1b9_34 (x : Evidence) :
    review check_f9cd050fb1b9_34 x = .criminal ↔ supported check_f9cd050fb1b9_34 x :=
  supported_iff check_f9cd050fb1b9_34 x
example : tests check_f9cd050fb1b9_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35382b1984c0_74 : Rule := ⟨"35382b1984c0_74", .criminal, "构成犯罪的"⟩
theorem rule_35382b1984c0_74 (x : Evidence) :
    review check_35382b1984c0_74 x = .criminal ↔ supported check_35382b1984c0_74 x :=
  supported_iff check_35382b1984c0_74 x
example : tests check_35382b1984c0_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第三十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_837e4969f6ce_32 : Rule := ⟨"837e4969f6ce_32", .judicial, "构成犯罪的"⟩
theorem rule_837e4969f6ce_32 (x : Evidence) :
    review check_837e4969f6ce_32 x = .judicial ↔ supported check_837e4969f6ce_32 x :=
  supported_iff check_837e4969f6ce_32 x
example : tests check_837e4969f6ce_32 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_837e4969f6ce_33 : Rule := ⟨"837e4969f6ce_33", .judicial, "构成犯罪的"⟩
theorem rule_837e4969f6ce_33 (x : Evidence) :
    review check_837e4969f6ce_33 x = .judicial ↔ supported check_837e4969f6ce_33 x :=
  supported_iff check_837e4969f6ce_33 x
example : tests check_837e4969f6ce_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ff68e9000a86_42 : Rule := ⟨"ff68e9000a86_42", .judicial, "构成犯罪的"⟩
theorem rule_ff68e9000a86_42 (x : Evidence) :
    review check_ff68e9000a86_42 x = .judicial ↔ supported check_ff68e9000a86_42 x :=
  supported_iff check_ff68e9000a86_42 x
example : tests check_ff68e9000a86_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_161d08e058a3_28 : Rule := ⟨"161d08e058a3_28", .criminal, "构成犯罪的"⟩
theorem rule_161d08e058a3_28 (x : Evidence) :
    review check_161d08e058a3_28 x = .criminal ↔ supported check_161d08e058a3_28 x :=
  supported_iff check_161d08e058a3_28 x
example : tests check_161d08e058a3_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0a3e8b3a550_62 : Rule := ⟨"a0a3e8b3a550_62", .criminal, "构成犯罪的"⟩
theorem rule_a0a3e8b3a550_62 (x : Evidence) :
    review check_a0a3e8b3a550_62 x = .criminal ↔ supported check_a0a3e8b3a550_62 x :=
  supported_iff check_a0a3e8b3a550_62 x
example : tests check_a0a3e8b3a550_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第一百零四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_618dfc6ecd17_104 : Rule := ⟨"618dfc6ecd17_104", .criminal, "构成犯罪的"⟩
theorem rule_618dfc6ecd17_104 (x : Evidence) :
    review check_618dfc6ecd17_104 x = .criminal ↔ supported check_618dfc6ecd17_104 x :=
  supported_iff check_618dfc6ecd17_104 x
example : tests check_618dfc6ecd17_104 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第一百零七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_618dfc6ecd17_107 : Rule := ⟨"618dfc6ecd17_107", .criminal, "构成犯罪的"⟩
theorem rule_618dfc6ecd17_107 (x : Evidence) :
    review check_618dfc6ecd17_107 x = .criminal ↔ supported check_618dfc6ecd17_107 x :=
  supported_iff check_618dfc6ecd17_107 x
example : tests check_618dfc6ecd17_107 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54b4d3be4eb1_48 : Rule := ⟨"54b4d3be4eb1_48", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_54b4d3be4eb1_48 (x : Evidence) :
    review check_54b4d3be4eb1_48 x = .criminal ↔ supported check_54b4d3be4eb1_48 x :=
  supported_iff check_54b4d3be4eb1_48 x
example : tests check_54b4d3be4eb1_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8049c53ef6ec_52 : Rule := ⟨"8049c53ef6ec_52", .criminal, "构成犯罪的"⟩
theorem rule_8049c53ef6ec_52 (x : Evidence) :
    review check_8049c53ef6ec_52 x = .criminal ↔ supported check_8049c53ef6ec_52 x :=
  supported_iff check_8049c53ef6ec_52 x
example : tests check_8049c53ef6ec_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6cb481994a2c_31 : Rule := ⟨"6cb481994a2c_31", .criminal, "构成犯罪的"⟩
theorem rule_6cb481994a2c_31 (x : Evidence) :
    review check_6cb481994a2c_31 x = .criminal ↔ supported check_6cb481994a2c_31 x :=
  supported_iff check_6cb481994a2c_31 x
example : tests check_6cb481994a2c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6cb481994a2c_34 : Rule := ⟨"6cb481994a2c_34", .criminal, "构成犯罪的"⟩
theorem rule_6cb481994a2c_34 (x : Evidence) :
    review check_6cb481994a2c_34 x = .criminal ↔ supported check_6cb481994a2c_34 x :=
  supported_iff check_6cb481994a2c_34 x
example : tests check_6cb481994a2c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c771d5297f5d_30 : Rule := ⟨"c771d5297f5d_30", .criminal, "构成犯罪的"⟩
theorem rule_c771d5297f5d_30 (x : Evidence) :
    review check_c771d5297f5d_30 x = .criminal ↔ supported check_c771d5297f5d_30 x :=
  supported_iff check_c771d5297f5d_30 x
example : tests check_c771d5297f5d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27be0a16f300_62 : Rule := ⟨"27be0a16f300_62", .criminal, "构成犯罪的"⟩
theorem rule_27be0a16f300_62 (x : Evidence) :
    review check_27be0a16f300_62 x = .criminal ↔ supported check_27be0a16f300_62 x :=
  supported_iff check_27be0a16f300_62 x
example : tests check_27be0a16f300_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8d837087e819_5 : Rule := ⟨"8d837087e819_5", .regulations, "法律、法规另有规定的"⟩
theorem rule_8d837087e819_5 (x : Evidence) :
    review check_8d837087e819_5 x = .follow ↔ supported check_8d837087e819_5 x :=
  supported_iff check_8d837087e819_5 x
example : tests check_8d837087e819_5 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8d837087e819_10 : Rule := ⟨"8d837087e819_10", .regulations, "法律、法规另有规定的"⟩
theorem rule_8d837087e819_10 (x : Evidence) :
    review check_8d837087e819_10 x = .follow ↔ supported check_8d837087e819_10 x :=
  supported_iff check_8d837087e819_10 x
example : tests check_8d837087e819_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d837087e819_43 : Rule := ⟨"8d837087e819_43", .criminal, "构成犯罪的"⟩
theorem rule_8d837087e819_43 (x : Evidence) :
    review check_8d837087e819_43 x = .criminal ↔ supported check_8d837087e819_43 x :=
  supported_iff check_8d837087e819_43 x
example : tests check_8d837087e819_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d837087e819_46 : Rule := ⟨"8d837087e819_46", .criminal, "构成犯罪的"⟩
theorem rule_8d837087e819_46 (x : Evidence) :
    review check_8d837087e819_46 x = .criminal ↔ supported check_8d837087e819_46 x :=
  supported_iff check_8d837087e819_46 x
example : tests check_8d837087e819_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第五十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8d837087e819_50 : Rule := ⟨"8d837087e819_50", .judicial, "构成犯罪的"⟩
theorem rule_8d837087e819_50 (x : Evidence) :
    review check_8d837087e819_50 x = .judicial ↔ supported check_8d837087e819_50 x :=
  supported_iff check_8d837087e819_50 x
example : tests check_8d837087e819_50 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6acfc96cd556_43 : Rule := ⟨"6acfc96cd556_43", .criminal, "构成犯罪的"⟩
theorem rule_6acfc96cd556_43 (x : Evidence) :
    review check_6acfc96cd556_43 x = .criminal ↔ supported check_6acfc96cd556_43 x :=
  supported_iff check_6acfc96cd556_43 x
example : tests check_6acfc96cd556_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1f4b07838ae_34 : Rule := ⟨"b1f4b07838ae_34", .criminal, "构成犯罪的"⟩
theorem rule_b1f4b07838ae_34 (x : Evidence) :
    review check_b1f4b07838ae_34 x = .criminal ↔ supported check_b1f4b07838ae_34 x :=
  supported_iff check_b1f4b07838ae_34 x
example : tests check_b1f4b07838ae_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6a105acbdd2_35 : Rule := ⟨"d6a105acbdd2_35", .criminal, "构成犯罪的"⟩
theorem rule_d6a105acbdd2_35 (x : Evidence) :
    review check_d6a105acbdd2_35 x = .criminal ↔ supported check_d6a105acbdd2_35 x :=
  supported_iff check_d6a105acbdd2_35 x
example : tests check_d6a105acbdd2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36dcc2842532_28 : Rule := ⟨"36dcc2842532_28", .criminal, "构成犯罪的"⟩
theorem rule_36dcc2842532_28 (x : Evidence) :
    review check_36dcc2842532_28 x = .criminal ↔ supported check_36dcc2842532_28 x :=
  supported_iff check_36dcc2842532_28 x
example : tests check_36dcc2842532_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第五十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_bd71bb2d39e5_51 : Rule := ⟨"bd71bb2d39e5_51", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_bd71bb2d39e5_51 (x : Evidence) :
    review check_bd71bb2d39e5_51 x = .follow ↔ supported check_bd71bb2d39e5_51 x :=
  supported_iff check_bd71bb2d39e5_51 x
example : tests check_bd71bb2d39e5_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd47c9e6c64a_44 : Rule := ⟨"bd47c9e6c64a_44", .criminal, "构成犯罪的"⟩
theorem rule_bd47c9e6c64a_44 (x : Evidence) :
    review check_bd47c9e6c64a_44 x = .criminal ↔ supported check_bd47c9e6c64a_44 x :=
  supported_iff check_bd47c9e6c64a_44 x
example : tests check_bd47c9e6c64a_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2e73a7c2a80_72 : Rule := ⟨"d2e73a7c2a80_72", .criminal, "构成犯罪的"⟩
theorem rule_d2e73a7c2a80_72 (x : Evidence) :
    review check_d2e73a7c2a80_72 x = .criminal ↔ supported check_d2e73a7c2a80_72 x :=
  supported_iff check_d2e73a7c2a80_72 x
example : tests check_d2e73a7c2a80_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第五十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_eaf6eb99cbef_53 : Rule := ⟨"eaf6eb99cbef_53", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_eaf6eb99cbef_53 (x : Evidence) :
    review check_eaf6eb99cbef_53 x = .follow ↔ supported check_eaf6eb99cbef_53 x :=
  supported_iff check_eaf6eb99cbef_53 x
example : tests check_eaf6eb99cbef_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_83579ad42747_79 : Rule := ⟨"83579ad42747_79", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_83579ad42747_79 (x : Evidence) :
    review check_83579ad42747_79 x = .follow ↔ supported check_83579ad42747_79 x :=
  supported_iff check_83579ad42747_79 x
example : tests check_83579ad42747_79 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_996a48c15d98_43 : Rule := ⟨"996a48c15d98_43", .criminal, "构成犯罪的"⟩
theorem rule_996a48c15d98_43 (x : Evidence) :
    review check_996a48c15d98_43 x = .criminal ↔ supported check_996a48c15d98_43 x :=
  supported_iff check_996a48c15d98_43 x
example : tests check_996a48c15d98_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1bc5351dba3_40 : Rule := ⟨"c1bc5351dba3_40", .criminal, "构成犯罪的"⟩
theorem rule_c1bc5351dba3_40 (x : Evidence) :
    review check_c1bc5351dba3_40 x = .criminal ↔ supported check_c1bc5351dba3_40 x :=
  supported_iff check_c1bc5351dba3_40 x
example : tests check_c1bc5351dba3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、法规另有规定的，从其规定；
法律法规转致
-/
def check_061885a49bbc_52 : Rule := ⟨"061885a49bbc_52", .regulations, "对违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_061885a49bbc_52 (x : Evidence) :
    review check_061885a49bbc_52 x = .follow ↔ supported check_061885a49bbc_52 x :=
  supported_iff check_061885a49bbc_52 x
example : tests check_061885a49bbc_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21da0d8f9015_43 : Rule := ⟨"21da0d8f9015_43", .criminal, "构成犯罪的"⟩
theorem rule_21da0d8f9015_43 (x : Evidence) :
    review check_21da0d8f9015_43 x = .criminal ↔ supported check_21da0d8f9015_43 x :=
  supported_iff check_21da0d8f9015_43 x
example : tests check_21da0d8f9015_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21da0d8f9015_47 : Rule := ⟨"21da0d8f9015_47", .criminal, "构成犯罪的"⟩
theorem rule_21da0d8f9015_47 (x : Evidence) :
    review check_21da0d8f9015_47 x = .criminal ↔ supported check_21da0d8f9015_47 x :=
  supported_iff check_21da0d8f9015_47 x
example : tests check_21da0d8f9015_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df63097d177b_57 : Rule := ⟨"df63097d177b_57", .criminal, "构成犯罪的"⟩
theorem rule_df63097d177b_57 (x : Evidence) :
    review check_df63097d177b_57 x = .criminal ↔ supported check_df63097d177b_57 x :=
  supported_iff check_df63097d177b_57 x
example : tests check_df63097d177b_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afc61c98027f_46 : Rule := ⟨"afc61c98027f_46", .criminal, "构成犯罪的"⟩
theorem rule_afc61c98027f_46 (x : Evidence) :
    review check_afc61c98027f_46 x = .criminal ↔ supported check_afc61c98027f_46 x :=
  supported_iff check_afc61c98027f_46 x
example : tests check_afc61c98027f_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b197cccc512_37 : Rule := ⟨"9b197cccc512_37", .criminal, "构成犯罪的"⟩
theorem rule_9b197cccc512_37 (x : Evidence) :
    review check_9b197cccc512_37 x = .criminal ↔ supported check_9b197cccc512_37 x :=
  supported_iff check_9b197cccc512_37 x
example : tests check_9b197cccc512_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_06fceebdb4c2_49 : Rule := ⟨"06fceebdb4c2_49", .criminal, "构成犯罪的"⟩
theorem rule_06fceebdb4c2_49 (x : Evidence) :
    review check_06fceebdb4c2_49 x = .criminal ↔ supported check_06fceebdb4c2_49 x :=
  supported_iff check_06fceebdb4c2_49 x
example : tests check_06fceebdb4c2_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d81521eaaf1_58 : Rule := ⟨"2d81521eaaf1_58", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_2d81521eaaf1_58 (x : Evidence) :
    review check_2d81521eaaf1_58 x = .criminal ↔ supported check_2d81521eaaf1_58 x :=
  supported_iff check_2d81521eaaf1_58 x
example : tests check_2d81521eaaf1_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f367c1328ca0_42 : Rule := ⟨"f367c1328ca0_42", .criminal, "构成犯罪的"⟩
theorem rule_f367c1328ca0_42 (x : Evidence) :
    review check_f367c1328ca0_42 x = .criminal ↔ supported check_f367c1328ca0_42 x :=
  supported_iff check_f367c1328ca0_42 x
example : tests check_f367c1328ca0_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5d38638ae8f6_60 : Rule := ⟨"5d38638ae8f6_60", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_5d38638ae8f6_60 (x : Evidence) :
    review check_5d38638ae8f6_60 x = .follow ↔ supported check_5d38638ae8f6_60 x :=
  supported_iff check_5d38638ae8f6_60 x
example : tests check_5d38638ae8f6_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4d6dc9cb056_35 : Rule := ⟨"e4d6dc9cb056_35", .criminal, "构成犯罪的"⟩
theorem rule_e4d6dc9cb056_35 (x : Evidence) :
    review check_e4d6dc9cb056_35 x = .criminal ↔ supported check_e4d6dc9cb056_35 x :=
  supported_iff check_e4d6dc9cb056_35 x
example : tests check_e4d6dc9cb056_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4d6dc9cb056_36 : Rule := ⟨"e4d6dc9cb056_36", .criminal, "构成犯罪的"⟩
theorem rule_e4d6dc9cb056_36 (x : Evidence) :
    review check_e4d6dc9cb056_36 x = .criminal ↔ supported check_e4d6dc9cb056_36 x :=
  supported_iff check_e4d6dc9cb056_36 x
example : tests check_e4d6dc9cb056_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第三十九条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1719c6a94816_39 : Rule := ⟨"1719c6a94816_39", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_1719c6a94816_39 (x : Evidence) :
    review check_1719c6a94816_39 x = .criminal ↔ supported check_1719c6a94816_39 x :=
  supported_iff check_1719c6a94816_39 x
example : tests check_1719c6a94816_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a45a8e9afb35_29 : Rule := ⟨"a45a8e9afb35_29", .criminal, "构成犯罪的"⟩
theorem rule_a45a8e9afb35_29 (x : Evidence) :
    review check_a45a8e9afb35_29 x = .criminal ↔ supported check_a45a8e9afb35_29 x :=
  supported_iff check_a45a8e9afb35_29 x
example : tests check_a45a8e9afb35_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_323badb83ed1_23 : Rule := ⟨"323badb83ed1_23", .criminal, "构成犯罪的"⟩
theorem rule_323badb83ed1_23 (x : Evidence) :
    review check_323badb83ed1_23 x = .criminal ↔ supported check_323badb83ed1_23 x :=
  supported_iff check_323badb83ed1_23 x
example : tests check_323badb83ed1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_228549236539_53 : Rule := ⟨"228549236539_53", .criminal, "构成犯罪的"⟩
theorem rule_228549236539_53 (x : Evidence) :
    review check_228549236539_53 x = .criminal ↔ supported check_228549236539_53 x :=
  supported_iff check_228549236539_53 x
example : tests check_228549236539_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7233263cad29_42 : Rule := ⟨"7233263cad29_42", .criminal, "构成犯罪的"⟩
theorem rule_7233263cad29_42 (x : Evidence) :
    review check_7233263cad29_42 x = .criminal ↔ supported check_7233263cad29_42 x :=
  supported_iff check_7233263cad29_42 x
example : tests check_7233263cad29_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第九十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af7a4912421b_92 : Rule := ⟨"af7a4912421b_92", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_af7a4912421b_92 (x : Evidence) :
    review check_af7a4912421b_92 x = .criminal ↔ supported check_af7a4912421b_92 x :=
  supported_iff check_af7a4912421b_92 x
example : tests check_af7a4912421b_92 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d005060d1f86_20 : Rule := ⟨"d005060d1f86_20", .criminal, "构成犯罪的"⟩
theorem rule_d005060d1f86_20 (x : Evidence) :
    review check_d005060d1f86_20 x = .criminal ↔ supported check_d005060d1f86_20 x :=
  supported_iff check_d005060d1f86_20 x
example : tests check_d005060d1f86_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d005060d1f86_21 : Rule := ⟨"d005060d1f86_21", .criminal, "构成犯罪的"⟩
theorem rule_d005060d1f86_21 (x : Evidence) :
    review check_d005060d1f86_21 x = .criminal ↔ supported check_d005060d1f86_21 x :=
  supported_iff check_d005060d1f86_21 x
example : tests check_d005060d1f86_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d005060d1f86_23 : Rule := ⟨"d005060d1f86_23", .criminal, "构成犯罪的"⟩
theorem rule_d005060d1f86_23 (x : Evidence) :
    review check_d005060d1f86_23 x = .criminal ↔ supported check_d005060d1f86_23 x :=
  supported_iff check_d005060d1f86_23 x
example : tests check_d005060d1f86_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9fd83f97aa05_48 : Rule := ⟨"9fd83f97aa05_48", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_9fd83f97aa05_48 (x : Evidence) :
    review check_9fd83f97aa05_48 x = .follow ↔ supported check_9fd83f97aa05_48 x :=
  supported_iff check_9fd83f97aa05_48 x
example : tests check_9fd83f97aa05_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_017f367cf7cb_50 : Rule := ⟨"017f367cf7cb_50", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_017f367cf7cb_50 (x : Evidence) :
    review check_017f367cf7cb_50 x = .follow ↔ supported check_017f367cf7cb_50 x :=
  supported_iff check_017f367cf7cb_50 x
example : tests check_017f367cf7cb_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_980be898e706_44 : Rule := ⟨"980be898e706_44", .criminal, "构成犯罪的"⟩
theorem rule_980be898e706_44 (x : Evidence) :
    review check_980be898e706_44 x = .criminal ↔ supported check_980be898e706_44 x :=
  supported_iff check_980be898e706_44 x
example : tests check_980be898e706_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b111b306bc3f_63 : Rule := ⟨"b111b306bc3f_63", .criminal, "构成犯罪的"⟩
theorem rule_b111b306bc3f_63 (x : Evidence) :
    review check_b111b306bc3f_63 x = .criminal ↔ supported check_b111b306bc3f_63 x :=
  supported_iff check_b111b306bc3f_63 x
example : tests check_b111b306bc3f_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cf6228e3d8f_42 : Rule := ⟨"4cf6228e3d8f_42", .criminal, "构成犯罪的"⟩
theorem rule_4cf6228e3d8f_42 (x : Evidence) :
    review check_4cf6228e3d8f_42 x = .criminal ↔ supported check_4cf6228e3d8f_42 x :=
  supported_iff check_4cf6228e3d8f_42 x
example : tests check_4cf6228e3d8f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第七十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9d8aef24565_71 : Rule := ⟨"d9d8aef24565_71", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_d9d8aef24565_71 (x : Evidence) :
    review check_d9d8aef24565_71 x = .criminal ↔ supported check_d9d8aef24565_71 x :=
  supported_iff check_d9d8aef24565_71 x
example : tests check_d9d8aef24565_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65e1f07e5d9b_66 : Rule := ⟨"65e1f07e5d9b_66", .criminal, "构成犯罪的"⟩
theorem rule_65e1f07e5d9b_66 (x : Evidence) :
    review check_65e1f07e5d9b_66 x = .criminal ↔ supported check_65e1f07e5d9b_66 x :=
  supported_iff check_65e1f07e5d9b_66 x
example : tests check_65e1f07e5d9b_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f06651661462_26 : Rule := ⟨"f06651661462_26", .criminal, "构成犯罪的"⟩
theorem rule_f06651661462_26 (x : Evidence) :
    review check_f06651661462_26 x = .criminal ↔ supported check_f06651661462_26 x :=
  supported_iff check_f06651661462_26 x
example : tests check_f06651661462_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c592052d1b8_53 : Rule := ⟨"0c592052d1b8_53", .criminal, "构成犯罪的"⟩
theorem rule_0c592052d1b8_53 (x : Evidence) :
    review check_0c592052d1b8_53 x = .criminal ↔ supported check_0c592052d1b8_53 x :=
  supported_iff check_0c592052d1b8_53 x
example : tests check_0c592052d1b8_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3812f88f3c4d_24 : Rule := ⟨"3812f88f3c4d_24", .criminal, "构成犯罪的"⟩
theorem rule_3812f88f3c4d_24 (x : Evidence) :
    review check_3812f88f3c4d_24 x = .criminal ↔ supported check_3812f88f3c4d_24 x :=
  supported_iff check_3812f88f3c4d_24 x
example : tests check_3812f88f3c4d_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3812f88f3c4d_25 : Rule := ⟨"3812f88f3c4d_25", .criminal, "构成犯罪的"⟩
theorem rule_3812f88f3c4d_25 (x : Evidence) :
    review check_3812f88f3c4d_25 x = .criminal ↔ supported check_3812f88f3c4d_25 x :=
  supported_iff check_3812f88f3c4d_25 x
example : tests check_3812f88f3c4d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3812f88f3c4d_26 : Rule := ⟨"3812f88f3c4d_26", .criminal, "构成犯罪的"⟩
theorem rule_3812f88f3c4d_26 (x : Evidence) :
    review check_3812f88f3c4d_26 x = .criminal ↔ supported check_3812f88f3c4d_26 x :=
  supported_iff check_3812f88f3c4d_26 x
example : tests check_3812f88f3c4d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_e7b1b9dea823_66 : Rule := ⟨"e7b1b9dea823_66", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_e7b1b9dea823_66 (x : Evidence) :
    review check_e7b1b9dea823_66 x = .follow ↔ supported check_e7b1b9dea823_66 x :=
  supported_iff check_e7b1b9dea823_66 x
example : tests check_e7b1b9dea823_66 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e9b7ef3c1a1_36 : Rule := ⟨"3e9b7ef3c1a1_36", .criminal, "构成犯罪的"⟩
theorem rule_3e9b7ef3c1a1_36 (x : Evidence) :
    review check_3e9b7ef3c1a1_36 x = .criminal ↔ supported check_3e9b7ef3c1a1_36 x :=
  supported_iff check_3e9b7ef3c1a1_36 x
example : tests check_3e9b7ef3c1a1_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e9b7ef3c1a1_37 : Rule := ⟨"3e9b7ef3c1a1_37", .criminal, "构成犯罪的"⟩
theorem rule_3e9b7ef3c1a1_37 (x : Evidence) :
    review check_3e9b7ef3c1a1_37 x = .criminal ↔ supported check_3e9b7ef3c1a1_37 x :=
  supported_iff check_3e9b7ef3c1a1_37 x
example : tests check_3e9b7ef3c1a1_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e9b7ef3c1a1_38 : Rule := ⟨"3e9b7ef3c1a1_38", .criminal, "构成犯罪的"⟩
theorem rule_3e9b7ef3c1a1_38 (x : Evidence) :
    review check_3e9b7ef3c1a1_38 x = .criminal ↔ supported check_3e9b7ef3c1a1_38 x :=
  supported_iff check_3e9b7ef3c1a1_38 x
example : tests check_3e9b7ef3c1a1_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e9b7ef3c1a1_39 : Rule := ⟨"3e9b7ef3c1a1_39", .criminal, "构成犯罪的"⟩
theorem rule_3e9b7ef3c1a1_39 (x : Evidence) :
    review check_3e9b7ef3c1a1_39 x = .criminal ↔ supported check_3e9b7ef3c1a1_39 x :=
  supported_iff check_3e9b7ef3c1a1_39 x
example : tests check_3e9b7ef3c1a1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0971a342a03_61 : Rule := ⟨"c0971a342a03_61", .criminal, "构成犯罪的"⟩
theorem rule_c0971a342a03_61 (x : Evidence) :
    review check_c0971a342a03_61 x = .criminal ↔ supported check_c0971a342a03_61 x :=
  supported_iff check_c0971a342a03_61 x
example : tests check_c0971a342a03_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0971a342a03_63 : Rule := ⟨"c0971a342a03_63", .criminal, "构成犯罪的"⟩
theorem rule_c0971a342a03_63 (x : Evidence) :
    review check_c0971a342a03_63 x = .criminal ↔ supported check_c0971a342a03_63 x :=
  supported_iff check_c0971a342a03_63 x
example : tests check_c0971a342a03_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10edd4804f41_47 : Rule := ⟨"10edd4804f41_47", .criminal, "构成犯罪的"⟩
theorem rule_10edd4804f41_47 (x : Evidence) :
    review check_10edd4804f41_47 x = .criminal ↔ supported check_10edd4804f41_47 x :=
  supported_iff check_10edd4804f41_47 x
example : tests check_10edd4804f41_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10edd4804f41_49 : Rule := ⟨"10edd4804f41_49", .criminal, "构成犯罪的"⟩
theorem rule_10edd4804f41_49 (x : Evidence) :
    review check_10edd4804f41_49 x = .criminal ↔ supported check_10edd4804f41_49 x :=
  supported_iff check_10edd4804f41_49 x
example : tests check_10edd4804f41_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ca409835cf5_50 : Rule := ⟨"1ca409835cf5_50", .criminal, "构成犯罪的"⟩
theorem rule_1ca409835cf5_50 (x : Evidence) :
    review check_1ca409835cf5_50 x = .criminal ↔ supported check_1ca409835cf5_50 x :=
  supported_iff check_1ca409835cf5_50 x
example : tests check_1ca409835cf5_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4717c4274ad_33 : Rule := ⟨"e4717c4274ad_33", .criminal, "构成犯罪的"⟩
theorem rule_e4717c4274ad_33 (x : Evidence) :
    review check_e4717c4274ad_33 x = .criminal ↔ supported check_e4717c4274ad_33 x :=
  supported_iff check_e4717c4274ad_33 x
example : tests check_e4717c4274ad_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05dc7d1961b0_52 : Rule := ⟨"05dc7d1961b0_52", .criminal, "构成犯罪的"⟩
theorem rule_05dc7d1961b0_52 (x : Evidence) :
    review check_05dc7d1961b0_52 x = .criminal ↔ supported check_05dc7d1961b0_52 x :=
  supported_iff check_05dc7d1961b0_52 x
example : tests check_05dc7d1961b0_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5ac868be2cc_14 : Rule := ⟨"b5ac868be2cc_14", .criminal, "构成犯罪的"⟩
theorem rule_b5ac868be2cc_14 (x : Evidence) :
    review check_b5ac868be2cc_14 x = .criminal ↔ supported check_b5ac868be2cc_14 x :=
  supported_iff check_b5ac868be2cc_14 x
example : tests check_b5ac868be2cc_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5ac868be2cc_15 : Rule := ⟨"b5ac868be2cc_15", .criminal, "构成犯罪的"⟩
theorem rule_b5ac868be2cc_15 (x : Evidence) :
    review check_b5ac868be2cc_15 x = .criminal ↔ supported check_b5ac868be2cc_15 x :=
  supported_iff check_b5ac868be2cc_15 x
example : tests check_b5ac868be2cc_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa4bd11ffd86_30 : Rule := ⟨"aa4bd11ffd86_30", .criminal, "构成犯罪的"⟩
theorem rule_aa4bd11ffd86_30 (x : Evidence) :
    review check_aa4bd11ffd86_30 x = .criminal ↔ supported check_aa4bd11ffd86_30 x :=
  supported_iff check_aa4bd11ffd86_30 x
example : tests check_aa4bd11ffd86_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_a6f93a69e05a_11 : Rule := ⟨"a6f93a69e05a_11", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_a6f93a69e05a_11 (x : Evidence) :
    review check_a6f93a69e05a_11 x = .follow ↔ supported check_a6f93a69e05a_11 x :=
  supported_iff check_a6f93a69e05a_11 x
example : tests check_a6f93a69e05a_11 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6f93a69e05a_30 : Rule := ⟨"a6f93a69e05a_30", .criminal, "构成犯罪的"⟩
theorem rule_a6f93a69e05a_30 (x : Evidence) :
    review check_a6f93a69e05a_30 x = .criminal ↔ supported check_a6f93a69e05a_30 x :=
  supported_iff check_a6f93a69e05a_30 x
example : tests check_a6f93a69e05a_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
