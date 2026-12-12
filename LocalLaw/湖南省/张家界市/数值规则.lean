import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第三十四条　市人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起十五日内由常务委员会报请省人民代表大会常务委员会批准，未经批准，不得施行。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff80808175265dd40176a767f4e22589 := remaining .day 15
theorem rule_ff80808175265dd40176a767f4e22589 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176a767f4e22589 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176a767f4e22589 .day 14, left_ff80808175265dd40176a767f4e22589 .day 15, left_ff80808175265dd40176a767f4e22589 .day 16, left_ff80808175265dd40176a767f4e22589 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文
第四十八条　违反本条例第三十八条第二款的规定，旅游经营者提供虚假旅游信息，误导旅游者的，由旅游主管部门责令改正，并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_2c90e5ba681ce0d4016855fef9b30e1b := inBand 500000 5000000
theorem rule_2c90e5ba681ce0d4016855fef9b30e1b (fen : Nat) :
    fine_2c90e5ba681ce0d4016855fef9b30e1b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5ba681ce0d4016855fef9b30e1b 499999, fine_2c90e5ba681ce0d4016855fef9b30e1b 500000, fine_2c90e5ba681ce0d4016855fef9b30e1b 5000000, fine_2c90e5ba681ce0d4016855fef9b30e1b 5000001) =
    (false, true, true, false) := by decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文
第二十四条　违反本条例第二十条规定，擅自处理未经林业主管部门确认死亡、核实注销的古树名木的，由市、县（区）林业主管部门或者其他有关部门没收违法所得，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff80808176f4df370176f9d00c02065b := inBand 50000 500000
theorem rule_ff80808176f4df370176f9d00c02065b (fen : Nat) :
    fine_ff80808176f4df370176f9d00c02065b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80808176f4df370176f9d00c02065b 49999, fine_ff80808176f4df370176f9d00c02065b 50000, fine_ff80808176f4df370176f9d00c02065b 500000, fine_ff80808176f4df370176f9d00c02065b 500001) =
    (false, true, true, false) := by decide

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文
第二十条　城镇绿化管理相关部门应当坚持处罚与教育相结合的原则，对于违法行为轻微并能及时纠正，没有造成损害后果的，不予行政处罚。
对于违反本条例规定应当予以处罚的，由城镇绿化主管部门按照下列规定执行；构成犯罪的，依法追究刑事责任：
（一）违反本条例第九条规定，擅自占用永久保护绿地或者毁坏永久保护绿地的，责令限期改正、恢复原状，并处所占用、毁损绿化用地面积每平方米一千元以上五千元以下的罚款；造成损失的，应当赔偿损失。
（二）违反本条例第十七条规定，未经许可擅自占用城镇绿地的，责令限期改正，恢复原状，可以并处所占绿地面积每平方米二百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任；经批准临时占用城镇绿地但未及时归还、恢复原状的，责令限期退还、恢复原状，可以并处所占绿地面积每平方米二百元以上五百元以下的罚款。
（三）违反本条例第十八条规定，擅自砍伐、移植或毁损城镇绿化树木的，责令停止违法行为，并处五百元以上五千元以下罚款；造成损失的，应当承担赔偿责任。
（四）违反本条例第十九条规定，损害城镇绿化及其设施的，责令停止侵害，恢复原状，可以并处五十元以上二百元以下罚款；造成损失的，应当赔偿损失。
违反本条例第十一条规定，建设项目未按照规划指标建设绿地的，责令限期改正；逾期不予改正或者改正后达不到规定的绿地率标准的，由城乡规划主管部门按照城乡规划法律法规处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161281b52065c70 := inBand 100000 500000
theorem rule_4028abcc612777930161281b52065c70 (fen : Nat) :
    fine_4028abcc612777930161281b52065c70 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161281b52065c70 99999, fine_4028abcc612777930161281b52065c70 100000, fine_4028abcc612777930161281b52065c70 500000, fine_4028abcc612777930161281b52065c70 500001) =
    (false, true, true, false) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第二十六条　因搬迁、变更、歇业、解散或者注销等不再需要招牌的，招牌设置人、场地所有人或者管理人应当自该情形发生之日起十日内自行拆除，并恢复载体原状，做好场地的清洗、修复等工作。
期限余量 · 「自该情形发生之日起十日内」
-/
def left_ff8081817e9b2546017f01a08596762e := remaining .day 10
theorem rule_ff8081817e9b2546017f01a08596762e (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017f01a08596762e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e9b2546017f01a08596762e .day 9, left_ff8081817e9b2546017f01a08596762e .day 10, left_ff8081817e9b2546017f01a08596762e .day 11, left_ff8081817e9b2546017f01a08596762e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文
第三十五条　违反本条例第二十条规定，未落实堆放物料扬尘污染防治要求的，根据监管职责由生态环境主管部门及其派出机构、城市管理主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181a1cf04ce01a1ed8a770f7a30 := inBand 1000000 10000000
theorem rule_ff808181a1cf04ce01a1ed8a770f7a30 (fen : Nat) :
    fine_ff808181a1cf04ce01a1ed8a770f7a30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a1ed8a770f7a30 999999, fine_ff808181a1cf04ce01a1ed8a770f7a30 1000000, fine_ff808181a1cf04ce01a1ed8a770f7a30 10000000, fine_ff808181a1cf04ce01a1ed8a770f7a30 10000001) =
    (false, true, true, false) := by decide

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文
第四十六条　违反本条例第二十一条第二项规定的，由城市管理综合执法部门责令改正;拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80808172b5f6e30172c02550de05fa := inBand 10000 50000
theorem rule_ff80808172b5f6e30172c02550de05fa (fen : Nat) :
    fine_ff80808172b5f6e30172c02550de05fa fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80808172b5f6e30172c02550de05fa 9999, fine_ff80808172b5f6e30172c02550de05fa 10000, fine_ff80808172b5f6e30172c02550de05fa 50000, fine_ff80808172b5f6e30172c02550de05fa 50001) =
    (false, true, true, false) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第十五条　消费者在旅游团队购物场所购买商品的，有权自收到商品之日起三十日内退货，且无需说明理由，但消费者定作的商品、鲜活易腐的商品除外。
经营者收到消费者退回商品后，应当在三日内办结。
期限余量 · 「自收到商品之日起三十日内」
-/
def left_ff8081819b697249019b87f66b806e9c := remaining .day 30
theorem rule_ff8081819b697249019b87f66b806e9c (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b87f66b806e9c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b87f66b806e9c .day 29, left_ff8081819b697249019b87f66b806e9c .day 30, left_ff8081819b697249019b87f66b806e9c .day 31, left_ff8081819b697249019b87f66b806e9c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文
第十四条　损坏、非法占用景区无障碍设施或者擅自改变其用途的，由景区主管部门给予警告，责令限期改正；逾期未改正的，对单位处一万元以上三万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818a22132f018a6d5c33a117da := inBand 1000000 3000000
theorem rule_ff8081818a22132f018a6d5c33a117da (fen : Nat) :
    fine_ff8081818a22132f018a6d5c33a117da fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818a22132f018a6d5c33a117da 999999, fine_ff8081818a22132f018a6d5c33a117da 1000000, fine_ff8081818a22132f018a6d5c33a117da 3000000, fine_ff8081818a22132f018a6d5c33a117da 3000001) =
    (false, true, true, false) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第十八条　经营性停车场经营管理者应当依法办理营业执照、税务等相关手续，并提供24小时停车服务。经营管理者应当在投入使用之日的十五日前到公安机关交通管理部门备案，并提交下列材料：按照规定报送停车设施名称、类型、所有人或者管理人名称或者姓名、泊位数量、方位图和平面示意图、收费标准、营业执照等信息，备案资料应当真实准确。备案事项发生变更的，经营管理者应当自变更之日起十日内向原备案机关变更备案信息。
本条例施行前停车设施已经投入开放使用的，经营者应当在本条例施行之日起二个月内，参照前款规定办理证照以及备案。
任何单位和个人不得无证经营停车设施。
期限余量 · 「自变更之日起十日内」
-/
def left_ff80818188c8adb8018900ee46fb2014 := remaining .day 10
theorem rule_ff80818188c8adb8018900ee46fb2014 (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb8018900ee46fb2014 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818188c8adb8018900ee46fb2014 .day 9, left_ff80818188c8adb8018900ee46fb2014 .day 10, left_ff80818188c8adb8018900ee46fb2014 .day 11, left_ff80818188c8adb8018900ee46fb2014 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第四十二条　违反本条例第三十三条第二款规定的，由卫生健康主管部门责令改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8080816eea6bee016ef7e0a8662d50 := inBand 100000 500000
theorem rule_ff8080816eea6bee016ef7e0a8662d50 (fen : Nat) :
    fine_ff8080816eea6bee016ef7e0a8662d50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816eea6bee016ef7e0a8662d50 99999, fine_ff8080816eea6bee016ef7e0a8662d50 100000, fine_ff8080816eea6bee016ef7e0a8662d50 500000, fine_ff8080816eea6bee016ef7e0a8662d50 500001) =
    (false, true, true, false) := by decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文
第十七条　生活垃圾收集、运输单位违反本规定第十三条规定将已分类的生活垃圾混合收集、运输，或者对生活垃圾不应收尽收的，由城市管理部门处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181a1cf04ce01a1ed8db2407a60 := inBand 500000 5000000
theorem rule_ff808181a1cf04ce01a1ed8db2407a60 (fen : Nat) :
    fine_ff808181a1cf04ce01a1ed8db2407a60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a1ed8db2407a60 499999, fine_ff808181a1cf04ce01a1ed8db2407a60 500000, fine_ff808181a1cf04ce01a1ed8db2407a60 5000000, fine_ff808181a1cf04ce01a1ed8db2407a60 5000001) =
    (false, true, true, false) := by decide

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文
第七条　违反本规定第五条禁止行为，未引起森林火灾的，由乡（镇）人民政府、街道办事处责令改正，拒不改正的，对个人可以处一百元以上五百元以下罚款，对单位可以处一千元以上三千元以下罚款；引起森林火灾的，依法依规进行处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181927f0e7b019449147f516f77 := inBand 100000 300000
theorem rule_ff808181927f0e7b019449147f516f77 (fen : Nat) :
    fine_ff808181927f0e7b019449147f516f77 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181927f0e7b019449147f516f77 99999, fine_ff808181927f0e7b019449147f516f77 100000, fine_ff808181927f0e7b019449147f516f77 300000, fine_ff808181927f0e7b019449147f516f77 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
