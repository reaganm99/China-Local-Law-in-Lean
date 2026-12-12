import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文
第八条　养犬登记证、犬牌遗失或者损毁的，养犬人应当自遗失或者损毁之日起三十日内申请补办。
养犬人登记信息变更的，应当自信息变更之日起三十日内申请办理变更登记。
犬只死亡的，应当及时送犬只收容留检场所进行无害化处理，不得随意丢弃犬只尸体，并自犬只死亡之日起三十日内办理注销登记。
期限余量 · 「自信息变更之日起三十日内」
-/
def left_ff808181927f0e7b0194e49809b73d66 := remaining .day 30
theorem rule_ff808181927f0e7b0194e49809b73d66 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0194e49809b73d66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0194e49809b73d66 .day 29, left_ff808181927f0e7b0194e49809b73d66 .day 30, left_ff808181927f0e7b0194e49809b73d66 .day 31, left_ff808181927f0e7b0194e49809b73d66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文
第二十六条　违反本条例第十七条规定，二次供水水质不符合国家规定的生活饮用水卫生标准的，由城市供水主管部门处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_2c90e5b9681cdbbd01684f532ed70bde := inBand 1000000 2000000
theorem rule_2c90e5b9681cdbbd01684f532ed70bde (fen : Nat) :
    fine_2c90e5b9681cdbbd01684f532ed70bde fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_2c90e5b9681cdbbd01684f532ed70bde 999999, fine_2c90e5b9681cdbbd01684f532ed70bde 1000000, fine_2c90e5b9681cdbbd01684f532ed70bde 2000000, fine_2c90e5b9681cdbbd01684f532ed70bde 2000001) =
    (false, true, true, false) := by decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文
第二十七条　违反本条例第九条规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由生态环境主管部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819fad31e2019fd656c2a13830 := inBand 1000000 10000000
theorem rule_ff8081819fad31e2019fd656c2a13830 (fen : Nat) :
    fine_ff8081819fad31e2019fd656c2a13830 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819fad31e2019fd656c2a13830 999999, fine_ff8081819fad31e2019fd656c2a13830 1000000, fine_ff8081819fad31e2019fd656c2a13830 10000000, fine_ff8081819fad31e2019fd656c2a13830 10000001) =
    (false, true, true, false) := by decide

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文
第三十八条　违反本条例第十八条第二款第三项规定，未即时清除犬只在公共场所排放粪便的，在城市建成区以及市、区（县）人民政府确定实行城镇化管理的其他区域，由城市管理综合执法主管部门处以二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80808175265dd40176095bb87d3266 := inBand 2000 5000
theorem rule_ff80808175265dd40176095bb87d3266 (fen : Nat) :
    fine_ff80808175265dd40176095bb87d3266 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80808175265dd40176095bb87d3266 1999, fine_ff80808175265dd40176095bb87d3266 2000, fine_ff80808175265dd40176095bb87d3266 5000, fine_ff80808175265dd40176095bb87d3266 5001) =
    (false, true, true, false) := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文
第三十三条　违反本条例第十七条第一款规定，损毁堤防、护岸、闸坝等水工程建筑物，损毁防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施的，由水行政主管部门除责令其纠正违法行为、赔偿损失、采取补救措施外，可以并处警告、一万元以上五万元以下罚款；应当给予治安管理处罚的，按照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0931019348e3feb67dab := inBand 1000000 5000000
theorem rule_ff808181927f0931019348e3feb67dab (fen : Nat) :
    fine_ff808181927f0931019348e3feb67dab fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0931019348e3feb67dab 999999, fine_ff808181927f0931019348e3feb67dab 1000000, fine_ff808181927f0931019348e3feb67dab 5000000, fine_ff808181927f0931019348e3feb67dab 5000001) =
    (false, true, true, false) := by decide

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文
第十五条　住房和城乡建设部门应当将海绵城市建设内容纳入建设工程质量监管范围，会同有关部门对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查。
建设单位对海绵城市建设工程质量承担首要责任，应当在设计、施工、监理等招标文件和合同中载明项目海绵城市建设具体内容、标准、技术规范，并组织设计、施工、监理等相关单位全面落实。施工单位应当建立健全海绵城市建设施工质量检验制度，做好隐蔽工程的质量检查和记录。隐蔽工程在隐蔽前，施工单位应当通知建设单位和建设工程质量监督机构。
建设单位不得明示或者暗示设计单位或者施工单位违反工程建设强制性标准，降低海绵城市建设工程质量；不得明示或者暗示施工单位使用不符合海绵城市建设要求的建筑材料、建筑构配件和设备。违反规定的，由依法负责该建设项目工程质量安全监管的住房和建设或者交通运输、水行政等行业主管部门责令限期改正，处二十万元以上五十万元以下罚款。
施工单位应当按照批准的工程设计图纸施工，在施工过程中不得擅自去除、降低或者削减设计图纸中海绵城市设施的具体功能、标准等内容，不得偷工减料；应当对使用的建筑材料、建筑构配件和设备进行检验，未经检验或者检验不合格的，不得使用。违反本规定，由依法负责该建设项目工程质量安全监管的住房和建设或者交通运输、水行政等行业主管部门责令限期改正，处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8081818e750bc6018eb6478bd34be9 := inBand 20000000 50000000
theorem rule_ff8081818e750bc6018eb6478bd34be9 (fen : Nat) :
    fine_ff8081818e750bc6018eb6478bd34be9 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081818e750bc6018eb6478bd34be9 19999999, fine_ff8081818e750bc6018eb6478bd34be9 20000000, fine_ff8081818e750bc6018eb6478bd34be9 50000000, fine_ff8081818e750bc6018eb6478bd34be9 50000001) =
    (false, true, true, false) := by decide

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文
第五十二条　违反本条例规定，从事生活垃圾处理的单位有下列行为的，由环境卫生主管部门责令改正，处以罚款：
（一）将已分类的生活垃圾混合处理的，处以二万元以上十万元以下的罚款；
（二）未经批准擅自停业、歇业的，处以五万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819fad3f6e019fd656d4923479 := inBand 2000000 10000000
theorem rule_ff8081819fad3f6e019fd656d4923479 (fen : Nat) :
    fine_ff8081819fad3f6e019fd656d4923479 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd656d4923479 1999999, fine_ff8081819fad3f6e019fd656d4923479 2000000, fine_ff8081819fad3f6e019fd656d4923479 10000000, fine_ff8081819fad3f6e019fd656d4923479 10000001) =
    (false, true, true, false) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第三十三条　违反本条例第二十条第（一）项规定，有下列行为之一的，由县级以上人民政府文物行政主管部门或者公安机关处五十元以上二百元以下罚款：
（一）在照金革命旧址上刻划、涂画、张贴的；
（二）在核定公布为文物保护单位的照金革命旧址标志上刻划、涂画、张贴的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817f3b2e8d017f7a12035d5ec9 := inBand 5000 20000
theorem rule_ff8081817f3b2e8d017f7a12035d5ec9 (fen : Nat) :
    fine_ff8081817f3b2e8d017f7a12035d5ec9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f7a12035d5ec9 4999, fine_ff8081817f3b2e8d017f7a12035d5ec9 5000, fine_ff8081817f3b2e8d017f7a12035d5ec9 20000, fine_ff8081817f3b2e8d017f7a12035d5ec9 20001) =
    (false, true, true, false) := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文
第十二条　禁止在饮用水水源保护区内使用农药，丢弃农药、农药包装物或者清洗施药器械。
违反前款规定的，由生态环境主管部门责令改正，对个人处一千元以上一万元以下罚款，对单位处五万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818199e72aa4019a28ea00490d39 := inBand 100000 1000000
theorem rule_ff80818199e72aa4019a28ea00490d39 (fen : Nat) :
    fine_ff80818199e72aa4019a28ea00490d39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818199e72aa4019a28ea00490d39 99999, fine_ff80818199e72aa4019a28ea00490d39 100000, fine_ff80818199e72aa4019a28ea00490d39 1000000, fine_ff80818199e72aa4019a28ea00490d39 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
