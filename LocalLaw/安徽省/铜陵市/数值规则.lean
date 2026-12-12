import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文
第二十四条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报送省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127dbac0e1a7f := remaining .day 15
theorem rule_4028abcc61277793016127dbac0e1a7f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dbac0e1a7f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127dbac0e1a7f .day 14, left_4028abcc61277793016127dbac0e1a7f .day 15, left_4028abcc61277793016127dbac0e1a7f .day 16, left_4028abcc61277793016127dbac0e1a7f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十五条　违反本条例第二十条规定，养犬人携带犬只进入犬只禁止进入的场所的，由城市管理行政执法部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181842c261c018560e338777f32 := inBand 5000 20000
theorem rule_ff808181842c261c018560e338777f32 (fen : Nat) :
    fine_ff808181842c261c018560e338777f32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181842c261c018560e338777f32 4999, fine_ff808181842c261c018560e338777f32 5000, fine_ff808181842c261c018560e338777f32 20000, fine_ff808181842c261c018560e338777f32 20001) =
    (false, true, true, false) := by decide

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文
第二十三条　交通运输主管部门和城市公共汽车客运经营企业应当分别建立完善投诉受理和处理制度，接受乘客投诉。
交通运输主管部门和城市公共汽车客运经营企业应当自接到投诉之日起十日内将处理情况答复投诉人。
期限余量 · 「自接到投诉之日起十日内」
-/
def left_ff8081819150458d0191b19e4b4160f3 := remaining .day 10
theorem rule_ff8081819150458d0191b19e4b4160f3 (used : Nat) :
    (∃ r : Int, left_ff8081819150458d0191b19e4b4160f3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150458d0191b19e4b4160f3 .day 9, left_ff8081819150458d0191b19e4b4160f3 .day 10, left_ff8081819150458d0191b19e4b4160f3 .day 11, left_ff8081819150458d0191b19e4b4160f3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第二十三条　违反本条例第十三条规定，利用城市内自然水体清洗车辆、污物影响市容环境卫生的，由城市管理行政执法部门处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def fine_ff8081818c24df58018c8a388d625436 := inBand 5000 50000
theorem rule_ff8081818c24df58018c8a388d625436 (fen : Nat) :
    fine_ff8081818c24df58018c8a388d625436 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081818c24df58018c8a388d625436 4999, fine_ff8081818c24df58018c8a388d625436 5000, fine_ff8081818c24df58018c8a388d625436 50000, fine_ff8081818c24df58018c8a388d625436 50001) =
    (false, true, true, false) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文
第三十一条　有下列行为之一的，由城市绿化行政主管部门予以处罚：
（一）违反本条例第十二条规定，建设项目竣工后未达到规定的绿地率标准的，责令限期改正或者采取其他补救措施；
（二）违反本条例第十五条第一款规定，从自然山林或者乡镇农村移植非生产绿地内胸径二十厘米以上的树木用于城市绿化建设的，处树木同期市场价格一倍以上五倍以下罚款；
（三）违反本条例第十七条第二款规定，闲置土地和超过半年未开工的建设项目用地未进行临时绿化的，责令限期改正，逾期未改正的，处二万元以上十万元以下的罚款；
（四）违反本条例第十九条规定，工程建设项目的附属绿化工程设计方案未经批准或未按照批准的设计方案施工的，责令停止施工，限期改正或者采取其他补救措施；
（五）违反本条例第二十条规定，建设单位未按照规定完成附属绿化工程建设的，应当责令在此后的第一个绿化季节完成绿化，交付使用；
（六）违反本条例第二十五条第二款规定，擅自占用城市绿化用地的，责令限期退还、恢复原状，处所占绿地每平方米五百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任；
（七）违反本条例第二十五条第四款规定，擅自在公园绿地内新增游憩、服务、管理等设施，或者改变既有设施使用功能的，责令限期改正，处一万元以上三万元以下的罚款；
（八）违反本条例第二十五第五款规定，商业、服务摊点不服从公共绿地管理单位管理的，给予警告，可以并处一百元以上五百元以下的罚款；情节严重的，可以提请工商行政管理部门吊销营业执照；
（九）违反本条例第二十六条规定，擅自移植、砍伐树木的，责令停止侵害，按照规定补植树木或者采取其他补救措施，处每棵一千元以上五千元以下的罚款；造成损失的，依法承担赔偿责任；
（十）违反本条例第二十八条规定，损坏城市绿化及设施的，责令停止侵害，恢复原状，处二百元以上一千元以下的罚款；情节严重的，处一千元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_2c90e5ba6200715a0164cf390647063a := inBand 1000000 3000000
theorem rule_2c90e5ba6200715a0164cf390647063a (fen : Nat) :
    fine_2c90e5ba6200715a0164cf390647063a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6200715a0164cf390647063a 999999, fine_2c90e5ba6200715a0164cf390647063a 1000000, fine_2c90e5ba6200715a0164cf390647063a 3000000, fine_2c90e5ba6200715a0164cf390647063a 3000001) =
    (false, true, true, false) := by decide

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文
第三十一条　违反本条例第二十四条第一项、第二项规定的，由文物行政主管部门责令改正，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_4028abcc612777930161281f4e4b60ba := inBand 20000 100000
theorem rule_4028abcc612777930161281f4e4b60ba (fen : Nat) :
    fine_4028abcc612777930161281f4e4b60ba fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161281f4e4b60ba 19999, fine_4028abcc612777930161281f4e4b60ba 20000, fine_4028abcc612777930161281f4e4b60ba 100000, fine_4028abcc612777930161281f4e4b60ba 100001) =
    (false, true, true, false) := by decide

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文
第三十一条　违反本办法第十条、第十九条规定，砂浆混凝土搅拌生产过程中未采取扬尘污染防治措施的，由县级以上人民政府经济和信息化部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80808176f4df3701773d940d255e6b := inBand 2000000 10000000
theorem rule_ff80808176f4df3701773d940d255e6b (fen : Nat) :
    fine_ff80808176f4df3701773d940d255e6b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808176f4df3701773d940d255e6b 1999999, fine_ff80808176f4df3701773d940d255e6b 2000000, fine_ff80808176f4df3701773d940d255e6b 10000000, fine_ff80808176f4df3701773d940d255e6b 10000001) =
    (false, true, true, false) := by decide

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文
第三十六条　违反本条例第十一条第七项规定，装修房屋未按照有关规定采取措施控制噪声，严重干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff541ea01a08a4139615b7e := inBand 20000 100000
theorem rule_ff8081819ff541ea01a08a4139615b7e (fen : Nat) :
    fine_ff8081819ff541ea01a08a4139615b7e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a4139615b7e 19999, fine_ff8081819ff541ea01a08a4139615b7e 20000, fine_ff8081819ff541ea01a08a4139615b7e 100000, fine_ff8081819ff541ea01a08a4139615b7e 100001) =
    (false, true, true, false) := by decide

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文
第二十六条　违反本条例第二十四条第二款规定，电梯使用单位使用电梯未按照规定办理使用登记的，由市场监督管理部门责令限期改正；逾期未改正的，责令停止使用电梯，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b01966174160b1ad3 := inBand 1000000 10000000
theorem rule_ff808181927f0e7b01966174160b1ad3 (fen : Nat) :
    fine_ff808181927f0e7b01966174160b1ad3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b01966174160b1ad3 999999, fine_ff808181927f0e7b01966174160b1ad3 1000000, fine_ff808181927f0e7b01966174160b1ad3 10000000, fine_ff808181927f0e7b01966174160b1ad3 10000001) =
    (false, true, true, false) := by decide

/- 《铜陵市燃放经营烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
原文
第十四条　违反本规定第七条第一款、第二款规定的，由应急管理部门责令停止违法行为，对批发企业处两万元以上十万元以下罚款，对零售经营者处一千元以上五千元以下罚款，并没收非法物品和违法所得；情节严重的，依法吊销烟花爆竹经营许可证。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a08a41dc27379d := inBand 100000 500000
theorem rule_ff8081819ff54a6401a08a41dc27379d (fen : Nat) :
    fine_ff8081819ff54a6401a08a41dc27379d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a08a41dc27379d 99999, fine_ff8081819ff54a6401a08a41dc27379d 100000, fine_ff8081819ff54a6401a08a41dc27379d 500000, fine_ff8081819ff54a6401a08a41dc27379d 500001) =
    (false, true, true, false) := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文
第四十条　违反第二十条第一款规定，未按照分类要求将生活垃圾投放至相应的收集容器的，由市容环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54a6401a08a419045379a := inBand 10000 100000
theorem rule_ff8081819ff54a6401a08a419045379a (fen : Nat) :
    fine_ff8081819ff54a6401a08a419045379a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a08a419045379a 9999, fine_ff8081819ff54a6401a08a419045379a 10000, fine_ff8081819ff54a6401a08a419045379a 100000, fine_ff8081819ff54a6401a08a419045379a 100001) =
    (false, true, true, false) := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第十八条　违反本条例第十一条第二款规定，餐厨垃圾收集、运输、处置企业未建立台账或者未执行联单制度的，由城市管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f127601932d6ff3095b3b := inBand 100000 500000
theorem rule_ff808181927f127601932d6ff3095b3b (fen : Nat) :
    fine_ff808181927f127601932d6ff3095b3b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f127601932d6ff3095b3b 99999, fine_ff808181927f127601932d6ff3095b3b 100000, fine_ff808181927f127601932d6ff3095b3b 500000, fine_ff808181927f127601932d6ff3095b3b 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
