import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文
第三十一条　专利侵权纠纷的行政处理决定或者法院判决生效后，同一侵权人再次侵犯同一专利权的，除依法承担民事责任外，由市专利管理部门责令改正，没收违法所得，可以并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_4028abcc6127779301612854c8c5143a := inBand 2000000 20000000
theorem rule_4028abcc6127779301612854c8c5143a (fen : Nat) :
    fine_4028abcc6127779301612854c8c5143a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_4028abcc6127779301612854c8c5143a 1999999, fine_4028abcc6127779301612854c8c5143a 2000000, fine_4028abcc6127779301612854c8c5143a 20000000, fine_4028abcc6127779301612854c8c5143a 20000001) =
    (false, true, true, false) := by decide

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文
第三十三条　违反本条例第十六条第一款、第二十九条第（一）至（六）项规定的，由人民防空主管部门给予警告，责令限期改正，并对个人处一千元以上五千元以下的罚款，对单位处一万元以上五万元以下罚款；造成损失的，应当依法赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127f334d23321 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127f334d23321 (fen : Nat) :
    fine_4028abcc61277793016127f334d23321 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f334d23321 999999, fine_4028abcc61277793016127f334d23321 1000000, fine_4028abcc61277793016127f334d23321 5000000, fine_4028abcc61277793016127f334d23321 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第二十一条　企业工会应当将职工代表大会筹备方案报送上一级工会，上一级工会应当自收到筹备方案之日起三日内提出指导意见；企业工会应当将职工代表大会的决议、决定于闭会后七日内报送上一级工会备案。
期限余量 · 「自收到筹备方案之日起三日内」
-/
def left_4028abcc61277793016127eb90c72b37 := remaining .day 3
theorem rule_4028abcc61277793016127eb90c72b37 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eb90c72b37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127eb90c72b37 .day 2, left_4028abcc61277793016127eb90c72b37 .day 3, left_4028abcc61277793016127eb90c72b37 .day 4, left_4028abcc61277793016127eb90c72b37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文
第五十四条　违反本条例规定，损坏公园绿地设施的，由城市管理、水利、自然资源和规划等部门根据各自职责，责令停止侵害，处一百元以上五百元以下的罚款；造成损失的，应当承担赔偿责任；应当给予治安管理处罚的，依照《[中华人民共和国治安管理处罚法](javascript:SLC(188539,0))》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808181869cda400186a12587d1750b := inBand 10000 50000
theorem rule_ff808181869cda400186a12587d1750b (fen : Nat) :
    fine_ff808181869cda400186a12587d1750b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181869cda400186a12587d1750b 9999, fine_ff808181869cda400186a12587d1750b 10000, fine_ff808181869cda400186a12587d1750b 50000, fine_ff808181869cda400186a12587d1750b 50001) =
    (false, true, true, false) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第二十七条　经营者在线路经营权期限内需要终止营运的，应当在终止营运之日的六十日前，向市交通行政主管部门提出书面申请。市交通行政主管部门应当自收到申请之日起三十日内予以答复，并确定新的经营者。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc61277793016127e3aa5122b5 := remaining .day 30
theorem rule_4028abcc61277793016127e3aa5122b5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3aa5122b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e3aa5122b5 .day 29, left_4028abcc61277793016127e3aa5122b5 .day 30, left_4028abcc61277793016127e3aa5122b5 .day 31, left_4028abcc61277793016127e3aa5122b5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第二十二条　重点管理区内，公安机关应当自收到养犬登记申请材料之日起二个工作日内完成审核。符合要求的，予以登记，并发放养犬登记证、登记标识；不符合要求的，不予登记。
期限余量 · 「自收到养犬登记申请材料之日起二个工作日内」
-/
def left_ff80818180adc6080180d120f1536727 := remaining .workday 2
theorem rule_ff80818180adc6080180d120f1536727 (used : Nat) :
    (∃ r : Int, left_ff80818180adc6080180d120f1536727 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80818180adc6080180d120f1536727 .workday 1, left_ff80818180adc6080180d120f1536727 .workday 2, left_ff80818180adc6080180d120f1536727 .workday 3, left_ff80818180adc6080180d120f1536727 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文
第十六条　违反本办法第十一条第（二）项、第（三）项规定，毁坏生产路、桥涵，挖掘、填埋排水沟，挖坑取土的，由农业综合开发机构责令限期改正，并处以50元以上200元以下罚款；违反第（一）项、第（四）项、第（五）项、第（六）项规定的，由相关部门依法予以处罚；造成损失的，依法承担赔偿责任；违反治安管理处罚规定的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_4028abcc61277793016127d18195111f := inBand 5000 20000
theorem rule_4028abcc61277793016127d18195111f (fen : Nat) :
    fine_4028abcc61277793016127d18195111f fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127d18195111f 4999, fine_4028abcc61277793016127d18195111f 5000, fine_4028abcc61277793016127d18195111f 20000, fine_4028abcc61277793016127d18195111f 20001) =
    (false, true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第十五条　经规划许可的地下管线建设工程开工前，建设单位应当委托具备相应测绘资质的中介机构进行验线并出具验线报告，符合规划要求的，规划行政管理部门应当自收到验线报告之日起三个工作日内核发验线确认书。建设单位收到验线确认书后，方可开工建设。
地下管线建设工程竣工后，建设单位应当向规划行政管理部门申请规划核实。未经核实或者经核实不符合规划要求的，不得组织竣工验收。
期限余量 · 「自收到验线报告之日起三个工作日内」
-/
def left_4028abcc61277793016127d612ec1511 := remaining .workday 3
theorem rule_4028abcc61277793016127d612ec1511 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d612ec1511 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127d612ec1511 .workday 2, left_4028abcc61277793016127d612ec1511 .workday 3, left_4028abcc61277793016127d612ec1511 .workday 4, left_4028abcc61277793016127d612ec1511 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文
第四十二条　违反本条例规定，建设单位未向住房城乡建设主管部门或者其他有关部门移交建设工程档案的，责令改正，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081817e00906b017e0e1603612daf := inBand 1000000 10000000
theorem rule_ff8081817e00906b017e0e1603612daf (fen : Nat) :
    fine_ff8081817e00906b017e0e1603612daf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817e00906b017e0e1603612daf 999999, fine_ff8081817e00906b017e0e1603612daf 1000000, fine_ff8081817e00906b017e0e1603612daf 10000000, fine_ff8081817e00906b017e0e1603612daf 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第二十八条　建设工程开工前和建筑基础施工完成后，建设单位或者个人应当委托具有相应资质的规划技术服务中介机构验线并出具验线报告，报城乡规划主管部门审核。符合规划要求的，城乡规划主管部门应当自收到验线报告之日起三个工作日内核发验线确认书。建设单位或者个人收到验线确认书后，方可开工或者继续施工。
期限余量 · 「自收到验线报告之日起三个工作日内」
-/
def left_4028abcc61277793016127e569622475 := remaining .workday 3
theorem rule_4028abcc61277793016127e569622475 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e569622475 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127e569622475 .workday 2, left_4028abcc61277793016127e569622475 .workday 3, left_4028abcc61277793016127e569622475 .workday 4, left_4028abcc61277793016127e569622475 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文
第三十四条　违反本条例规定，有下列情形之一的，由城市管理行政执法部门按照下列规定处罚；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）违反本条例第十二条规定，在城市绿线内新建、改建、扩建建筑物、构筑物及其他设施，严重影响城市规划的，责令停止建设、限期拆除违法建筑物、构筑物或者其他设施；影响城市规划，尚可采取改正措施的，责令限期改正，并按土建工程造价3%以上10%以下处以罚款；
（二）违反本条例第二十六条规定，擅自占用城市绿地的，责令限期退还，恢复原貌，并按照每平方米100元以上200元以下处以罚款；
（三）违反本条例第二十七条第（一）、（二）、（三）、（五）项规定，损坏城市绿化的，责令限期改正，处以20元以上200元以下罚款；违反第（四）项规定，损伤致死树木的，处以每株1000元以上5000元以下罚款；
（四）违反本条例第二十八条规定，擅自砍伐城区树木的，责令停止侵害，处以砍伐树木价值3倍以上5倍以下的罚款；擅自移植的，责令停止侵害，处以移植树木价值2倍以下的罚款；
（五）违反本条例第三十一条规定，擅自修剪公共绿地内和道路绿化树木的，责令停止侵害，处以每株200元以上1000元以下罚款；因擅自修剪造成树木死亡的，处以树木价值3倍以上5倍以下罚款；
（六）违反本条例第三十三条规定，造成古树名木损伤的，处以每株1000元以上3000元以下罚款；擅自移植古树名木的，处以每株5000元以上10000元以下罚款；砍伐古树名木的，处以每株10000元以上30000元以下罚款。
罚款区间 · 「10000元以上30000元以下罚款」
-/
def fine_4028abcc61277793016127f31d3f3304 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127f31d3f3304 (fen : Nat) :
    fine_4028abcc61277793016127f31d3f3304 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127f31d3f3304 999999, fine_4028abcc61277793016127f31d3f3304 1000000, fine_4028abcc61277793016127f31d3f3304 3000000, fine_4028abcc61277793016127f31d3f3304 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文
第二十五条　违反本办法第十二条、第十四条规定，非法占用基本农田的，由土地行政主管部门责令其限期退还，恢复土地原状，可以并处每平方米15元以上30元以下的罚款；情节严重、构成犯罪的，依法追究刑事责任。
罚款区间 · 「15元以上30元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec092b11d02e7 := inBand 1500 3000
theorem rule_ff8080816eb1afb8016ec092b11d02e7 (fen : Nat) :
    fine_ff8080816eb1afb8016ec092b11d02e7 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 1500 :=
  offset_iff 1500 3000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec092b11d02e7 1499, fine_ff8080816eb1afb8016ec092b11d02e7 1500, fine_ff8080816eb1afb8016ec092b11d02e7 3000, fine_ff8080816eb1afb8016ec092b11d02e7 3001) =
    (false, true, true, false) := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第三十条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报有批准权的人民政府批准，责令拆除或者关闭：
（一）在一级保护区内新建、改建、扩建与供水设施、防洪设施和水源地保护无关的建设项目的；
（二）在二级保护区内新建、改建、扩建排放污染物建设项目的；
（三）在一级保护区、二级保护区内建设畜禽养殖场的；
（四）在准保护区内新建、改建、扩建有毒有害、放射性物质、无隔离设施的输油、输气管道以及其他对水质有严重污染的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54ab801a0236da73a59c2 := inBand 10000000 50000000
theorem rule_ff8081819ff54ab801a0236da73a59c2 (fen : Nat) :
    fine_ff8081819ff54ab801a0236da73a59c2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0236da73a59c2 9999999, fine_ff8081819ff54ab801a0236da73a59c2 10000000, fine_ff8081819ff54ab801a0236da73a59c2 50000000, fine_ff8081819ff54ab801a0236da73a59c2 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文
第三十六条　违反本办法规定，施工单位未采取有效防尘降尘措施的，由城市管理部门责令改正，处以一万元以上十万元以下罚款；拒不改正的，责令停工整治，可以自责令改正的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818e750bc6018f052681d157b5 := inBand 1000000 10000000
theorem rule_ff8081818e750bc6018f052681d157b5 (fen : Nat) :
    fine_ff8081818e750bc6018f052681d157b5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818e750bc6018f052681d157b5 999999, fine_ff8081818e750bc6018f052681d157b5 1000000, fine_ff8081818e750bc6018f052681d157b5 10000000, fine_ff8081818e750bc6018f052681d157b5 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第四十五条　违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自在城市道路上开设路口或者设置车行坡道的；
（二）擅自在城市桥梁或者城市道路照明设施上设置广告牌或者其他挂浮物的；
（三）在城市桥梁安全保护范围内擅自从事影响桥梁安全作业的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819c46f9bb019c51047c784124 := inBand 200000 2000000
theorem rule_ff8081819c46f9bb019c51047c784124 (fen : Nat) :
    fine_ff8081819c46f9bb019c51047c784124 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819c46f9bb019c51047c784124 199999, fine_ff8081819c46f9bb019c51047c784124 200000, fine_ff8081819c46f9bb019c51047c784124 2000000, fine_ff8081819c46f9bb019c51047c784124 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第十七条　大型户外广告设施经验收合格，方可投入使用。
大型户外广告设施竣工后，按照国家有关建设工程质量管理规定和省户外广告设施检验规范要求需要进行检验的，户外广告设置人应当组织设计、施工、监理、检测等机构依据有关国家标准、技术规范对其工程质量进行验收，自验收合格之日起十五日内将户外广告设施检验合格文件报送区县城市管理主管部门备案。
户外广告设施检验合格文件应当载明户外广告设施的设计使用年限。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff80808175265dd401758be0e1495454 := remaining .day 15
theorem rule_ff80808175265dd401758be0e1495454 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401758be0e1495454 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd401758be0e1495454 .day 14, left_ff80808175265dd401758be0e1495454 .day 15, left_ff80808175265dd401758be0e1495454 .day 16, left_ff80808175265dd401758be0e1495454 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第四十六条　违反本条例规定，房地产开发企业未将商品房预售资金全部存入监管账户的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081818c24e05b018cafbcefc731c2 := inBand 10000000 50000000
theorem rule_ff8081818c24e05b018cafbcefc731c2 (fen : Nat) :
    fine_ff8081818c24e05b018cafbcefc731c2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081818c24e05b018cafbcefc731c2 9999999, fine_ff8081818c24e05b018cafbcefc731c2 10000000, fine_ff8081818c24e05b018cafbcefc731c2 50000000, fine_ff8081818c24e05b018cafbcefc731c2 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第四十五条　依法必须进行招标的工程建设项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交评标报告和中标结果。
期限余量 · 「自确定中标人之日起十五日内」
-/
def left_4028abcc61277793016127e3b81f22c2 := remaining .day 15
theorem rule_4028abcc61277793016127e3b81f22c2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3b81f22c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127e3b81f22c2 .day 14, left_4028abcc61277793016127e3b81f22c2 .day 15, left_4028abcc61277793016127e3b81f22c2 .day 16, left_4028abcc61277793016127e3b81f22c2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文
第十五条　违反本办法第九条规定，建设单位在现场搅拌混凝土、砂浆的，由住房城乡建设行政管理部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081752b7d4301758c0b6bc958a4 := inBand 1000000 3000000
theorem rule_ff808081752b7d4301758c0b6bc958a4 (fen : Nat) :
    fine_ff808081752b7d4301758c0b6bc958a4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081752b7d4301758c0b6bc958a4 999999, fine_ff808081752b7d4301758c0b6bc958a4 1000000, fine_ff808081752b7d4301758c0b6bc958a4 3000000, fine_ff808081752b7d4301758c0b6bc958a4 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第二十二条　文物行政部门自受理考古调查、勘探申请之日起四十个工作日内，应当组织完成考古调查、勘探，做出考古调查、勘探结果意见书，并送达建设单位。对没有文物埋藏的，建设单位收到意见书后即可施工；有文物埋藏的，文物行政部门应当依法组织进行原址保护、迁移或者发掘，建设单位应当予以配合。
期限余量 · 「自受理考古调查、勘探申请之日起四十个工作日内」
-/
def left_ff808081752b7d4301758cde3c785967 := remaining .workday 40
theorem rule_ff808081752b7d4301758cde3c785967 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301758cde3c785967 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .workday 40 used
example : (left_ff808081752b7d4301758cde3c785967 .workday 39, left_ff808081752b7d4301758cde3c785967 .workday 40, left_ff808081752b7d4301758cde3c785967 .workday 41, left_ff808081752b7d4301758cde3c785967 .day 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第四十五条　违反本条例规定，节能检测机构未按照民用建筑节能强制性标准检测，出具虚假检测报告的，由住房城乡建设行政主管部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808175265dd401758d0e5ecd5621 := inBand 1000000 3000000
theorem rule_ff80808175265dd401758d0e5ecd5621 (fen : Nat) :
    fine_ff80808175265dd401758d0e5ecd5621 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808175265dd401758d0e5ecd5621 999999, fine_ff80808175265dd401758d0e5ecd5621 1000000, fine_ff80808175265dd401758d0e5ecd5621 3000000, fine_ff80808175265dd401758d0e5ecd5621 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第二十四条　违反本规定第十条第（七）项规定的，责令停止违法行为，限期清除垃圾；逾期不清除的，由区、县以上林业行政主管部门代为清除，清理费用由违法者承担，按照垃圾占地面积，处以每平方米五元以上十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def fine_ff8080816eb1afb8016ec08173bd004b := inBand 500 1000
theorem rule_ff8080816eb1afb8016ec08173bd004b (fen : Nat) :
    fine_ff8080816eb1afb8016ec08173bd004b fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec08173bd004b 499, fine_ff8080816eb1afb8016ec08173bd004b 500, fine_ff8080816eb1afb8016ec08173bd004b 1000, fine_ff8080816eb1afb8016ec08173bd004b 1001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第十三条　市水行政主管部门应当自收到取水申请之日起四十五个工作日内决定批准或者不批准；对急需取水的，应当在二十个工作日内决定批准或者不批准。
取水单位或者个人取得取水申请批准文件后，方可建设取水工程。
取水工程竣工后，取水单位或者个人应当向市水行政主管部门提出验收申请，并提交有关技术资料。经验收合格的，核发取水许可证。
期限余量 · 「自收到取水申请之日起四十五个工作日内」
-/
def left_ff8080816eb1afb8016ec09994c2046f := remaining .workday 45
theorem rule_ff8080816eb1afb8016ec09994c2046f (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec09994c2046f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .workday 45 used
example : (left_ff8080816eb1afb8016ec09994c2046f .workday 44, left_ff8080816eb1afb8016ec09994c2046f .workday 45, left_ff8080816eb1afb8016ec09994c2046f .workday 46, left_ff8080816eb1afb8016ec09994c2046f .day 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第二十三条　依法应当进行消防设计审核、消防验收的建设工程，建设单位应当将消防设计审核申请、消防验收申请材料报公安机关消防机构进行审核、验收。
公安机关消防机构应当自受理消防设计审核申请、消防验收申请之日起二十个工作日内出具书面消防设计审核意见或者消防验收意见。
期限余量 · 「自受理消防设计审核申请、消防验收申请之日起二十个工作日内」
-/
def left_2c90e5b96214c5010163c906140b5591 := remaining .workday 20
theorem rule_2c90e5b96214c5010163c906140b5591 (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c5010163c906140b5591 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_2c90e5b96214c5010163c906140b5591 .workday 19, left_2c90e5b96214c5010163c906140b5591 .workday 20, left_2c90e5b96214c5010163c906140b5591 .workday 21, left_2c90e5b96214c5010163c906140b5591 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第八条　零售烟草制品，应当依法取得烟草专卖零售许可证。未取得烟草专卖零售许可证的，不得从事烟草制品零售业务。
申请烟草专卖零售许可证，应当向所在区县烟草专卖行政主管部门提出。申请材料齐全，符合法定形式的，烟草专卖行政主管部门应当予以受理，自受理申请之日起八个工作日内，作出许可或者不予许可的书面决定。需要延长期限的，经烟草专卖行政主管部门负责人批准，可以延长四个工作日，并将延长期限的理由书面告知申请人。
期限余量 · 「自受理申请之日起八个工作日内」
-/
def left_ff808081752b7d4301758d13d41459f9 := remaining .workday 8
theorem rule_ff808081752b7d4301758d13d41459f9 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301758d13d41459f9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 8 :=
  remaining_iff .workday 8 used
example : (left_ff808081752b7d4301758d13d41459f9 .workday 7, left_ff808081752b7d4301758d13d41459f9 .workday 8, left_ff808081752b7d4301758d13d41459f9 .workday 9, left_ff808081752b7d4301758d13d41459f9 .day 8) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第十条　新建、改建、扩建燃气工程项目，应当符合燃气发展规划，由建设单位按照国家和省规定报有关部门审批。
燃气工程项目开工建设前，建设单位应当向项目所在地的区县住房城乡建设主管部门申请领取施工许可证。区县住房城乡建设主管部门应当自收到申请之日起五个工作日内，对符合条件的建设单位颁发施工许可证。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff80818179faa362017a179d094810b9 := remaining .workday 5
theorem rule_ff80818179faa362017a179d094810b9 (used : Nat) :
    (∃ r : Int, left_ff80818179faa362017a179d094810b9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818179faa362017a179d094810b9 .workday 4, left_ff80818179faa362017a179d094810b9 .workday 5, left_ff80818179faa362017a179d094810b9 .workday 6, left_ff80818179faa362017a179d094810b9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第二十五条　筹备组应当自成立之日起九十日内组织召开首次业主大会会议。首次业主大会会议应当通过管理规约、业主大会议事规则，选举产生业主委员会成员。
业主委员会实行差额选举的，未当选业主委员会成员但得票数达到规定票数的候选人，可以当选业主委员会候补成员，候补成员的任期与业主委员会成员任期相同。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff8081819aedd63e019b356356360837 := remaining .day 90
theorem rule_ff8081819aedd63e019b356356360837 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b356356360837 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081819aedd63e019b356356360837 .day 89, left_ff8081819aedd63e019b356356360837 .day 90, left_ff8081819aedd63e019b356356360837 .day 91, left_ff8081819aedd63e019b356356360837 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十三条　违反本办法第十二条第二项规定，现制现售饮用水经营者未办理用水开户手续，擅自接水或者擅自使用转供水的，由水利主管部门责令限期改正，处三千元以上五千元以下的罚款。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def fine_ff8080816fbc57c101712942ee37398a := inBand 300000 500000
theorem rule_ff8080816fbc57c101712942ee37398a (fen : Nat) :
    fine_ff8080816fbc57c101712942ee37398a fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8080816fbc57c101712942ee37398a 299999, fine_ff8080816fbc57c101712942ee37398a 300000, fine_ff8080816fbc57c101712942ee37398a 500000, fine_ff8080816fbc57c101712942ee37398a 500001) =
    (false, true, true, false) := by decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文
第二十一条　违反本办法规定，未经定点从事生猪屠宰活动的，由畜牧兽医行政主管部门予以取缔，没收生猪、生猪产品、屠宰工具和设备以及违法所得，并处货值金额三倍以上五倍以下的罚款;货值金额难以确定的，对单位并处十万元以上二十万元以下的罚款，对个人并处五千元以上一万元以下的罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec08525eb009c := inBand 500000 1000000
theorem rule_ff8080816eb1afb8016ec08525eb009c (fen : Nat) :
    fine_ff8080816eb1afb8016ec08525eb009c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec08525eb009c 499999, fine_ff8080816eb1afb8016ec08525eb009c 500000, fine_ff8080816eb1afb8016ec08525eb009c 1000000, fine_ff8080816eb1afb8016ec08525eb009c 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文
第二十一条　违反本条例规定，在水库管理范围内从事网箱养殖的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0236e7fce59c7 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a0236e7fce59c7 (fen : Nat) :
    fine_ff8081819ff54ab801a0236e7fce59c7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0236e7fce59c7 1999999, fine_ff8081819ff54ab801a0236e7fce59c7 2000000, fine_ff8081819ff54ab801a0236e7fce59c7 10000000, fine_ff8081819ff54ab801a0236e7fce59c7 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第二十二条　电梯使用管理单位应当按照安全技术规范逐台建立电梯安全技术档案。
电梯使用管理单位变更的，原使用管理单位应当自变更之日起三日内移交全部电梯安全技术档案。
期限余量 · 「自变更之日起三日内」
-/
def left_ff8081817e00906b017e0e1b77d72ddd := remaining .day 3
theorem rule_ff8081817e00906b017e0e1b77d72ddd (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0e1b77d72ddd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817e00906b017e0e1b77d72ddd .day 2, left_ff8081817e00906b017e0e1b77d72ddd .day 3, left_ff8081817e00906b017e0e1b77d72ddd .day 4, left_ff8081817e00906b017e0e1b77d72ddd .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文
第二十二条　违反本规定第十条、第十一条规定举办焰火晚会以及其他大型燃放活动的，由公安机关责令停止燃放，并对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808177e757ac0177eca981740766 := inBand 1000000 5000000
theorem rule_ff80808177e757ac0177eca981740766 (fen : Nat) :
    fine_ff80808177e757ac0177eca981740766 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e757ac0177eca981740766 999999, fine_ff80808177e757ac0177eca981740766 1000000, fine_ff80808177e757ac0177eca981740766 5000000, fine_ff80808177e757ac0177eca981740766 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第四十五条　重点用能单位未按照规定要求开展能源审计的，由发展改革部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808081752b7d4301758be94fe0580e := inBand 500000 2000000
theorem rule_ff808081752b7d4301758be94fe0580e (fen : Nat) :
    fine_ff808081752b7d4301758be94fe0580e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808081752b7d4301758be94fe0580e 499999, fine_ff808081752b7d4301758be94fe0580e 500000, fine_ff808081752b7d4301758be94fe0580e 2000000, fine_ff808081752b7d4301758be94fe0580e 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文
第六条　授予荣誉市民称号按照下列程序办理：
（一）受理推荐的部门应当自收到推荐报告之日起三十日内调查核实，提出审核意见；
（二）符合授予条件的，由市人民政府外事部门统一向社会公示，市人民政府常务会议讨论通过，由市人民政府向市人民代表大会常务委员会提出授予荣誉市民称号的议案；
（三）市人民代表大会常务委员会审议作出授予荣誉市民称号的决定。审议决定前，可以交有关专门委员会进行审议，提出书面意见；
（四）市人民政府根据市人民代表大会常务委员会授予荣誉市民称号的决定，向被授予荣誉市民称号的人士颁发荣誉市民证书和证章。
荣誉市民证书由市长签署并颁发。荣誉市民证书和证章由市人民政府统一制作。
期限余量 · 「自收到推荐报告之日起三十日内」
-/
def left_ff80808175265dd401758bf7ef2354c1 := remaining .day 30
theorem rule_ff80808175265dd401758bf7ef2354c1 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401758bf7ef2354c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd401758bf7ef2354c1 .day 29, left_ff80808175265dd401758bf7ef2354c1 .day 30, left_ff80808175265dd401758bf7ef2354c1 .day 31, left_ff80808175265dd401758bf7ef2354c1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文
第二十六条　违反本条例规定，移动或者破坏水库保护界桩、界碑、防护设施的，由水行政管理部门责令停止违法行为，赔偿损失或者采取补救措施，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081819ff54a6401a0236c838b763d := inBand 50000 300000
theorem rule_ff8081819ff54a6401a0236c838b763d (fen : Nat) :
    fine_ff8081819ff54a6401a0236c838b763d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081819ff54a6401a0236c838b763d 49999, fine_ff8081819ff54a6401a0236c838b763d 50000, fine_ff8081819ff54a6401a0236c838b763d 300000, fine_ff8081819ff54a6401a0236c838b763d 300001) =
    (false, true, true, false) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第四十五条　 **违反本条例第三十三条第一款第一项至第三项规定的，由卫生健康主管部门处一万元以上五万元以下罚款。
违反本条例第三十三条第一款第四项至第八项规定的，由公安机关依法处理。
擅自设置的"120"以外的急救服务电话，由市卫生健康主管部门报请通信管理部门予以关闭，收回号码资源。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818179faa403017a18b5d0971730 := inBand 1000000 5000000
theorem rule_ff80818179faa403017a18b5d0971730 (fen : Nat) :
    fine_ff80818179faa403017a18b5d0971730 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818179faa403017a18b5d0971730 999999, fine_ff80818179faa403017a18b5d0971730 1000000, fine_ff80818179faa403017a18b5d0971730 5000000, fine_ff80818179faa403017a18b5d0971730 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
