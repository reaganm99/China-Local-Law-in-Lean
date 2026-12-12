import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文
第四十条　地方性法规经市人民代表大会或者其常务委员会通过后，由常务委员会报请省人民代表大会常务委员会批准。常务委员会有关工作机构，在地方性法规通过之日起十五日内，将报请批准地方性法规的书面报告、地方性法规文本、说明和法律法规依据报送省人民代表大会常务委员会。
期限余量 · 「十五日内」
-/
def left_2c90e5bb681ce128016884039c5e1b1a := remaining .day 15
theorem rule_2c90e5bb681ce128016884039c5e1b1a (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce128016884039c5e1b1a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb681ce128016884039c5e1b1a .day 14, left_2c90e5bb681ce128016884039c5e1b1a .day 15, left_2c90e5bb681ce128016884039c5e1b1a .day 16, left_2c90e5bb681ce128016884039c5e1b1a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文
第二十五条　违反本条例第二十条规定，擅自在地方铁路线路安全保护区内实施修建工程的，由地方铁路管理机构责令其停止施工并限期拆除；逾期未拆除的，强制拆除，对责任单位处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016128617aec2097 := inBand 2000000 10000000
theorem rule_4028abcc61277793016128617aec2097 (fen : Nat) :
    fine_4028abcc61277793016128617aec2097 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128617aec2097 1999999, fine_4028abcc61277793016128617aec2097 2000000, fine_4028abcc61277793016128617aec2097 10000000, fine_4028abcc61277793016128617aec2097 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第二十三条　经审定的修建性详细规划或者建设工程设计方案应当作为建设工程规划许可证的附件。
城乡规划主管部门应当将审定的修建性详细规划、建设工程设计方案的总平面图或者有特殊规划要求的建筑单体设计方案，自审定之日起20日内依法予以公布，涉及保密内容的除外。
期限余量 · 「自审定之日起20日内」
-/
def left_4028abcc61277793016127f43650344b := remaining .day 20
theorem rule_4028abcc61277793016127f43650344b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f43650344b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127f43650344b .day 19, left_4028abcc61277793016127f43650344b .day 20, left_4028abcc61277793016127f43650344b .day 21, left_4028abcc61277793016127f43650344b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第三十三条　用水性质一经核定，供水企业应当根据核定的用水性质与用户签订《城市供用水合同》，并自签订之日起三个工作日内按照合同约定开始供水。
用户不得擅自变更用水性质。
期限余量 · 「自签订之日起三个工作日内」
-/
def left_4028abcc61277793016128153e5a55f1 := remaining .workday 3
theorem rule_4028abcc61277793016128153e5a55f1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128153e5a55f1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016128153e5a55f1 .workday 2, left_4028abcc61277793016128153e5a55f1 .workday 3, left_4028abcc61277793016128153e5a55f1 .workday 4, left_4028abcc61277793016128153e5a55f1 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十四条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向市供热行政主管部门提出申请。市供热行政主管部门应当自收到申请之日起二十日内作出是否批准的决定。准予停业或者歇业的，应当收回供热许可证，并对供热范围内的用户用热作出妥善安排；未准予停业或者歇业的，应当书面说明理由。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_4028abcc61277793016127fbedd93ce3 := remaining .day 20
theorem rule_4028abcc61277793016127fbedd93ce3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fbedd93ce3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127fbedd93ce3 .day 19, left_4028abcc61277793016127fbedd93ce3 .day 20, left_4028abcc61277793016127fbedd93ce3 .day 21, left_4028abcc61277793016127fbedd93ce3 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第三十五条　违反本条例第十三条规定，未经交通运输主管部门确定，擅自从事城市公共汽车线路运营的，由交通运输主管部门责令停止运营，没收违法所得，并处二万元以上三万元以下的罚款。
罚款区间 · 「二万元以上三万元以下的罚款」
-/
def fine_ff8081818f19d612018fa58e34593538 := inBand 2000000 3000000
theorem rule_ff8081818f19d612018fa58e34593538 (fen : Nat) :
    fine_ff8081818f19d612018fa58e34593538 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (fine_ff8081818f19d612018fa58e34593538 1999999, fine_ff8081818f19d612018fa58e34593538 2000000, fine_ff8081818f19d612018fa58e34593538 3000000, fine_ff8081818f19d612018fa58e34593538 3000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文
第三十二条　违反本条例第十一条规定，在城市道路两侧利用建筑物、构筑物的挑檐、阳台、房屋外墙以及设施搭建建筑物、构筑物的，由城市市容行政主管部门责令限期拆除；逾期未拆除的，经市人民政府批准予以强制拆除，并处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127f8d1c33978 := inBand 500000 1000000
theorem rule_4028abcc61277793016127f8d1c33978 (fen : Nat) :
    fine_4028abcc61277793016127f8d1c33978 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f8d1c33978 499999, fine_4028abcc61277793016127f8d1c33978 500000, fine_4028abcc61277793016127f8d1c33978 1000000, fine_4028abcc61277793016127f8d1c33978 1000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文
第三十条　有下列行为之一的，由市城市环境卫生行政主管部门予以处罚：
（一）违反本条例第七条规定，未经市城市环境卫生行政主管部门批准，擅自从事城市生活垃圾经营性服务活动的，给予警告，责令其停止经营行为；
（二）违反本条例第九条规定，未按照规划配套建设环境卫生设施的，责令限期补建；
（三）违反本条例第十二条规定，未经市城市环境卫生行政主管部门同意擅自设置垃圾处理场、粪便处理场的，责令限期清理，对责任单位处以1万元以上2万元以下的罚款；
（四）违反本条例第十四条规定，擅自拆迁环境卫生设施或者改变其使用性质的，责令限期补建或者恢复其使用性质，对责任单位处以设施造价2倍的罚款；
（五）违反本条例第二十四条规定，擅自处理有毒有害废弃物或者将其混入生活垃圾中排放的，责令立即改正，对责任单位或者责任人处以5000元以上1万元以下的罚款。
罚款区间 · 「1万元以上2万元以下的罚款」
-/
def fine_4028abcc6127779301612867bbff2673 := inBand 1000000 2000000
theorem rule_4028abcc6127779301612867bbff2673 (fen : Nat) :
    fine_4028abcc6127779301612867bbff2673 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612867bbff2673 999999, fine_4028abcc6127779301612867bbff2673 1000000, fine_4028abcc6127779301612867bbff2673 2000000, fine_4028abcc6127779301612867bbff2673 2000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文
第二十七条　绿地管理责任单位，因管理不善，造成花草树木及绿化设施损坏的，视其损坏程度，由市城市绿化行政主管部门对责任单位处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec078e8997e8f := inBand 100000 500000
theorem rule_ff8080816eb1afb8016ec078e8997e8f (fen : Nat) :
    fine_ff8080816eb1afb8016ec078e8997e8f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec078e8997e8f 99999, fine_ff8080816eb1afb8016ec078e8997e8f 100000, fine_ff8080816eb1afb8016ec078e8997e8f 500000, fine_ff8080816eb1afb8016ec078e8997e8f 500001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第四十一条　违反本条例第三十一条规定，履带车或者超重、超高等特殊车辆擅自在城市道路上行驶的，由城市道路管理行政部门责令改正，并可处以一万元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0d85a65e5120a := inBand 1000000 2000000
theorem rule_ff8081819ff54a6401a0d85a65e5120a (fen : Nat) :
    fine_ff8081819ff54a6401a0d85a65e5120a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0d85a65e5120a 999999, fine_ff8081819ff54a6401a0d85a65e5120a 1000000, fine_ff8081819ff54a6401a0d85a65e5120a 2000000, fine_ff8081819ff54a6401a0d85a65e5120a 2000001) =
    (false, true, true, false) := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第十五条　违反本条例第十一条规定，以拒绝进入现场等方式拒不接受生态环境主管部门或者其他负有堆场扬尘污染防治职责的部门对堆场扬尘污染防治的监督检查，或者在接受监督检查时弄虚作假的，由县级以上人民政府生态环境主管部门或者其他负有堆场扬尘污染防治职责的部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819bdff260019bf81c76f27e20 := inBand 2000000 20000000
theorem rule_ff8081819bdff260019bf81c76f27e20 (fen : Nat) :
    fine_ff8081819bdff260019bf81c76f27e20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819bdff260019bf81c76f27e20 1999999, fine_ff8081819bdff260019bf81c76f27e20 2000000, fine_ff8081819bdff260019bf81c76f27e20 20000000, fine_ff8081819bdff260019bf81c76f27e20 20000001) =
    (false, true, true, false) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第三十二条　违反本条例第十条规定，无道路运输经营许可证、道路运输证或者持无效道路运输证从事客运出租汽车经营的，由道路运输管理机构责令停止经营，没收违法所得，并处以3万元以上5万元以下的罚款。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def fine_4028abcc61277793016127f6d6283741 := inBand 3000000 5000000
theorem rule_4028abcc61277793016127f6d6283741 (fen : Nat) :
    fine_4028abcc61277793016127f6d6283741 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f6d6283741 2999999, fine_4028abcc61277793016127f6d6283741 3000000, fine_4028abcc61277793016127f6d6283741 5000000, fine_4028abcc61277793016127f6d6283741 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文
第十一条　技术合同登记机构在受理认定登记申请之日起十日内作出认定登记决定，符合《技术合同认定规则》的发给登记证明。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127f645763698 := remaining .day 10
theorem rule_4028abcc61277793016127f645763698 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f645763698 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127f645763698 .day 9, left_4028abcc61277793016127f645763698 .day 10, left_4028abcc61277793016127f645763698 .day 11, left_4028abcc61277793016127f645763698 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文
第三十五条　违反本条例第十二条规定，公共排水设施工程完工后，未经验收或者验收不合格投入生产或者使用的，由排水主管部门责令改正，可以并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808176d83e4a0176dfaa79ca0a57 := inBand 1000000 5000000
theorem rule_ff80808176d83e4a0176dfaa79ca0a57 (fen : Nat) :
    fine_ff80808176d83e4a0176dfaa79ca0a57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808176d83e4a0176dfaa79ca0a57 999999, fine_ff80808176d83e4a0176dfaa79ca0a57 1000000, fine_ff80808176d83e4a0176dfaa79ca0a57 5000000, fine_ff80808176d83e4a0176dfaa79ca0a57 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文
第二十一条　政务部门因依法履行职责的需要，可以直接通过共享平台获取无条件共享类政务数据资源。
有条件共享类政务数据资源，政务数据资源需求部门（以下简称需求部门）应当向提供政务数据资源的政务部门（以下简称提供部门）提出申请，提供部门应当自收到申请之日起5个工作日内予以答复。
提供部门同意共享的，应当授予相应共享权限，需求部门通过共享平台获取；提供部门不同意共享的，应当提供法律、法规、规章依据。
提供部门与需求部门就共享事项存在争议的，由大数据主管部门协调处理。
期限余量 · 「自收到申请之日起5个工作日内」
-/
def left_ff808181857bc62f018591b6d68826db := remaining .workday 5
theorem rule_ff808181857bc62f018591b6d68826db (used : Nat) :
    (∃ r : Int, left_ff808181857bc62f018591b6d68826db .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181857bc62f018591b6d68826db .workday 4, left_ff808181857bc62f018591b6d68826db .workday 5, left_ff808181857bc62f018591b6d68826db .workday 6, left_ff808181857bc62f018591b6d68826db .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文
第三十条　违反本条例第八条规定，在城市建成区内饲养畜禽，影响市容和环境卫生的，由住房和城乡建设部门责令限期处理或者予以没收，可以并处100元以上500元以下的罚款。
违反本条例第八条规定，随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物的，由住房和城乡建设部门责令其纠正违法行为、采取补救措施，可以并处警告或者50元的罚款。
相关执法部门应当建立不文明行为举报、投诉、查处制度，公布举报投诉电话、邮箱，受理举报、投诉，并对违反本条例规定的行为依据相关的法律、法规、规章予以查处。任何单位和个人发现不文明行为，有权举报、投诉。
罚款区间 · 「100元以上500元以下的罚款」
-/
def fine_ff8081817d283644017d362c93a53416 := inBand 10000 50000
theorem rule_ff8081817d283644017d362c93a53416 (fen : Nat) :
    fine_ff8081817d283644017d362c93a53416 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817d283644017d362c93a53416 9999, fine_ff8081817d283644017d362c93a53416 10000, fine_ff8081817d283644017d362c93a53416 50000, fine_ff8081817d283644017d362c93a53416 50001) =
    (false, true, true, false) := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文
第三十三条　违反本条例第十六条第三款规定，已建成的城市公共停车场未按照要求设置无障碍停车位，或者未保证肢体残疾人驾驶或者乘坐机动车使用无障碍停车位的，由市政公用设施行政主管部门或者城市管理综合执法机构责令限期改正;逾期未改正的，对停车场所有权人或者管理人处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff80818181d823c501821af13d7708ca := inBand 100000 1000000
theorem rule_ff80818181d823c501821af13d7708ca (fen : Nat) :
    fine_ff80818181d823c501821af13d7708ca fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818181d823c501821af13d7708ca 99999, fine_ff80818181d823c501821af13d7708ca 100000, fine_ff80818181d823c501821af13d7708ca 1000000, fine_ff80818181d823c501821af13d7708ca 1000001) =
    (false, true, true, false) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第二十八条　违反本条例第十四条规定使用毒鱼、电鱼、炸鱼等方式捕鱼，在城市河段内捕捞水生物的，由水行政主管部门责令停止违法行为，没收工具，对使用毒鱼、电鱼、炸鱼等方式捕鱼的，可并处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc612777930161285f9e931ecb := inBand 1000000 5000000
theorem rule_4028abcc612777930161285f9e931ecb (fen : Nat) :
    fine_4028abcc612777930161285f9e931ecb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285f9e931ecb 999999, fine_4028abcc612777930161285f9e931ecb 1000000, fine_4028abcc612777930161285f9e931ecb 5000000, fine_4028abcc612777930161285f9e931ecb 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文
第十三条　国家机关、社会团体、企业事业单位及个体工商户举办庆典活动燃放焰火的，应当经所在地公安机关批准。受理申请的公安机关应当自受理申请之日起十五日内对提交的申请进行审查，对符合条件的，予以批准；对不符合条件的，应当说明理由。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_4028abcc612777930161285910c81870 := remaining .day 15
theorem rule_4028abcc612777930161285910c81870 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285910c81870 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161285910c81870 .day 14, left_4028abcc612777930161285910c81870 .day 15, left_4028abcc612777930161285910c81870 .day 16, left_4028abcc612777930161285910c81870 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第二十二条　业主大会或者业主委员会的决定应当自决定作出之日起3日内，在物业管理区域内显著位置进行不少于7日的公告，决定对本物业管理区域内全体业主具有约束力。
期限余量 · 「自决定作出之日起3日内」
-/
def left_ff808181927f0931019351a1ddce1514 := remaining .day 3
theorem rule_ff808181927f0931019351a1ddce1514 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019351a1ddce1514 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f0931019351a1ddce1514 .day 2, left_ff808181927f0931019351a1ddce1514 .day 3, left_ff808181927f0931019351a1ddce1514 .day 4, left_ff808181927f0931019351a1ddce1514 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第四十二条　生活垃圾分类管理责任人违反本条例第二十二条规定，未尽到责任人职责的，由住房和城乡建设部门责令限期改正、通报批评；拒不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817f0c5d3c017f205f67746612 := inBand 100000 1000000
theorem rule_ff8081817f0c5d3c017f205f67746612 (fen : Nat) :
    fine_ff8081817f0c5d3c017f205f67746612 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817f0c5d3c017f205f67746612 99999, fine_ff8081817f0c5d3c017f205f67746612 100000, fine_ff8081817f0c5d3c017f205f67746612 1000000, fine_ff8081817f0c5d3c017f205f67746612 1000001) =
    (false, true, true, false) := by decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文
第二十二条　违反本条例第十四条规定，采矿权人未依法履行矿山地质环境治理和恢复义务的，由市、县国土资源行政主管部门责令限期治理；逾期不治理的，由市、县国土资源行政主管部门组织治理，费用由责任人承担，可以并处5000元以上5万元以下的罚款；情节严重的，依法吊销采矿许可证或者建议原发证机关依法吊销采矿许可证。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_4028abcc61277793016127fe511c3f73 := inBand 500000 5000000
theorem rule_4028abcc61277793016127fe511c3f73 (fen : Nat) :
    fine_4028abcc61277793016127fe511c3f73 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127fe511c3f73 499999, fine_4028abcc61277793016127fe511c3f73 500000, fine_4028abcc61277793016127fe511c3f73 5000000, fine_4028abcc61277793016127fe511c3f73 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文
第十二条　用人单位应当自用工之日起三十日内，为职工建立或者接续社会保险关系，依法参加社会保险，按时足额缴纳社会保险费。
鼓励用人单位根据本单位实际情况为职工建立补充保险。
期限余量 · 「自用工之日起三十日内」
-/
def left_ff8081818c24df58018cae74387a7c91 := remaining .day 30
theorem rule_ff8081818c24df58018cae74387a7c91 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cae74387a7c91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018cae74387a7c91 .day 29, left_ff8081818c24df58018cae74387a7c91 .day 30, left_ff8081818c24df58018cae74387a7c91 .day 31, left_ff8081818c24df58018cae74387a7c91 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文
第三十八条　违反本条例第十六条规定，生产或者销售用能产品的单位和个人未在用能产品说明书或者产品标识上如实标明能耗指标的，由县级以上人民政府管理产品质量监督工作的部门责令限期改正，逾期不改正的，可以处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612800a6c84207 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612800a6c84207 (fen : Nat) :
    fine_4028abcc6127779301612800a6c84207 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612800a6c84207 999999, fine_4028abcc6127779301612800a6c84207 1000000, fine_4028abcc6127779301612800a6c84207 5000000, fine_4028abcc6127779301612800a6c84207 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第十七条　缴款人要求退还非税收入的，应当向执收单位提出书面申请。执收单位应当自接到申请日起5个工作日内审核，对不符合退还规定的，直接答复并说明理由；对符合退还规定的，报同级财政部门审批。财政部门应当自受理之日起10个工作日内办理审批和退还。执收单位应当自收到退还款项之日起3个工作日内退还缴款人。
期限余量 · 「自受理之日起10个工作日内」
-/
def left_4028abcc6127779301612801566342d1 := remaining .workday 10
theorem rule_4028abcc6127779301612801566342d1 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612801566342d1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612801566342d1 .workday 9, left_4028abcc6127779301612801566342d1 .workday 10, left_4028abcc6127779301612801566342d1 .workday 11, left_4028abcc6127779301612801566342d1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
