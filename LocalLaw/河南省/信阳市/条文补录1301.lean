import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十一条（节选）　建设单位不得承诺或者诱导物业买受人实施违法建设或者违法装修；
直接禁止行为
-/
def check_f56bef3f9b7c_21 : Rule := ⟨.direct, "建设单位", "", "承诺或者诱导物业买受人实施违法建设或者违法装修"⟩
theorem rule_f56bef3f9b7c_21 (e : Evidence) :
    review check_f56bef3f9b7c_21 e = .conflict ↔ conflictFacts check_f56bef3f9b7c_21 e :=
  conflict_iff check_f56bef3f9b7c_21 e
example : tests check_f56bef3f9b7c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十一条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者其他废弃物。
直接禁止行为
-/
def check_37343e54f7f2_21 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者其他废弃物"⟩
theorem rule_37343e54f7f2_21 (e : Evidence) :
    review check_37343e54f7f2_21 e = .conflict ↔ conflictFacts check_37343e54f7f2_21 e :=
  conflict_iff check_37343e54f7f2_21 e
example : tests check_37343e54f7f2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十四条（节选）　污水治理设施已建成并投入使用的，禁止向村庄内的道路、河道、坑塘、沟渠以及其他公共区域排放或者倾倒生活污水。
直接禁止行为
-/
def check_37343e54f7f2_24 : Rule := ⟨.direct, "污水治理设施已建成并投入使用的，", "", "向村庄内的道路、河道、坑塘、沟渠以及其他公共区域排放或者倾倒生活污水"⟩
theorem rule_37343e54f7f2_24 (e : Evidence) :
    review check_37343e54f7f2_24 e = .conflict ↔ conflictFacts check_37343e54f7f2_24 e :=
  conflict_iff check_37343e54f7f2_24 e
example : tests check_37343e54f7f2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十六条（节选）　禁止在村庄公共区域内乱堆粪便、垃圾、柴草、物料及其他破坏村容村貌和环境卫生的杂物。
直接禁止行为
-/
def check_37343e54f7f2_26 : Rule := ⟨.direct, "", "", "在村庄公共区域内乱堆粪便、垃圾、柴草、物料及其他破坏村容村貌和环境卫生的杂物"⟩
theorem rule_37343e54f7f2_26 (e : Evidence) :
    review check_37343e54f7f2_26 e = .conflict ↔ conflictFacts check_37343e54f7f2_26 e :=
  conflict_iff check_37343e54f7f2_26 e
example : tests check_37343e54f7f2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十条（节选）　不得要求居（村）民委员会办理列入负面清单内的工作事务。
直接禁止行为
-/
def check_dc728825f41d_40 : Rule := ⟨.direct, "", "", "要求居（村）民委员会办理列入负面清单内的工作事务"⟩
theorem rule_dc728825f41d_40 (e : Evidence) :
    review check_dc728825f41d_40 e = .conflict ↔ conflictFacts check_dc728825f41d_40 e :=
  conflict_iff check_dc728825f41d_40 e
example : tests check_dc728825f41d_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十二条（节选）　禁止将厨余垃圾直接排入城镇排水管网。
直接禁止行为
-/
def check_e96b4b3ef705_32 : Rule := ⟨.direct, "", "", "将厨余垃圾直接排入城镇排水管网"⟩
theorem rule_e96b4b3ef705_32 (e : Evidence) :
    review check_e96b4b3ef705_32 e = .conflict ↔ conflictFacts check_e96b4b3ef705_32 e :=
  conflict_iff check_e96b4b3ef705_32 e
example : tests check_e96b4b3ef705_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十六条（节选）　城市建成区内禁止饲养家禽、家畜。
直接禁止行为
-/
def check_e96b4b3ef705_36 : Rule := ⟨.direct, "城市建成区内", "", "饲养家禽、家畜"⟩
theorem rule_e96b4b3ef705_36 (e : Evidence) :
    review check_e96b4b3ef705_36 e = .conflict ↔ conflictFacts check_e96b4b3ef705_36 e :=
  conflict_iff check_e96b4b3ef705_36 e
example : tests check_e96b4b3ef705_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十八条（节选）　禁止将污水排入雨水管道、城区河道、明沟、暗渠或者将雨水排入污水管道。
直接禁止行为
-/
def check_667813961dc9_18 : Rule := ⟨.direct, "", "", "将污水排入雨水管道、城区河道、明沟、暗渠或者将雨水排入污水管道"⟩
theorem rule_667813961dc9_18 (e : Evidence) :
    review check_667813961dc9_18 e = .conflict ↔ conflictFacts check_667813961dc9_18 e :=
  conflict_iff check_667813961dc9_18 e
example : tests check_667813961dc9_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十一条（节选）　老旧小区改造不得减少绿化面积。
直接禁止行为
-/
def check_413eaeab29a8_21 : Rule := ⟨.direct, "老旧小区改造", "", "减少绿化面积"⟩
theorem rule_413eaeab29a8_21 (e : Evidence) :
    review check_413eaeab29a8_21 e = .conflict ↔ conflictFacts check_413eaeab29a8_21 e :=
  conflict_iff check_413eaeab29a8_21 e
example : tests check_413eaeab29a8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第三十一条（节选）　禁止砍伐、迁移古树名木及其后备资源。
直接禁止行为
-/
def check_413eaeab29a8_31 : Rule := ⟨.direct, "", "", "砍伐、迁移古树名木及其后备资源"⟩
theorem rule_413eaeab29a8_31 (e : Evidence) :
    review check_413eaeab29a8_31 e = .conflict ↔ conflictFacts check_413eaeab29a8_31 e :=
  conflict_iff check_413eaeab29a8_31 e
example : tests check_413eaeab29a8_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第十二条（节选）　禁止通过干扰采样、调换样品、改变监测条件、虚假监测、篡改或者伪造记录等方式对监测数据弄虚作假或者指使对监测数据弄虚作假。
直接禁止行为
-/
def check_ea33ca1693db_12 : Rule := ⟨.direct, "", "", "通过干扰采样、调换样品、改变监测条件、虚假监测、篡改或者伪造记录等方式对监测数据弄虚作假或者指使对监测数据弄虚作假"⟩
theorem rule_ea33ca1693db_12 (e : Evidence) :
    review check_ea33ca1693db_12 e = .conflict ↔ conflictFacts check_ea33ca1693db_12 e :=
  conflict_iff check_ea33ca1693db_12 e
example : tests check_ea33ca1693db_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第十六条（节选）　禁止生产、进口、销售和使用挥发性有机物含量不符合质量标准或者要求的原辅材料和产品。
直接禁止行为
-/
def check_ea33ca1693db_16 : Rule := ⟨.direct, "", "", "生产、进口、销售和使用挥发性有机物含量不符合质量标准或者要求的原辅材料和产品"⟩
theorem rule_ea33ca1693db_16 (e : Evidence) :
    review check_ea33ca1693db_16 e = .conflict ↔ conflictFacts check_ea33ca1693db_16 e :=
  conflict_iff check_ea33ca1693db_16 e
example : tests check_ea33ca1693db_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第三十条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_ea33ca1693db_30 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_ea33ca1693db_30 (e : Evidence) :
    review check_ea33ca1693db_30 e = .conflict ↔ conflictFacts check_ea33ca1693db_30 e :=
  conflict_iff check_ea33ca1693db_30 e
example : tests check_ea33ca1693db_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十六条（节选）　政务服务部门不得索要清单之外的证明。
直接禁止行为
-/
def check_1b4553b9c3f5_26 : Rule := ⟨.direct, "政务服务部门", "", "索要清单之外的证明"⟩
theorem rule_1b4553b9c3f5_26 (e : Evidence) :
    review check_1b4553b9c3f5_26 e = .conflict ↔ conflictFacts check_1b4553b9c3f5_26 e :=
  conflict_iff check_1b4553b9c3f5_26 e
example : tests check_1b4553b9c3f5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十九条（节选）　民宿经营者不得利用违法违章建筑开办民宿；
直接禁止行为
-/
def check_ab519164291f_19 : Rule := ⟨.direct, "民宿经营者", "", "利用违法违章建筑开办民宿"⟩
theorem rule_ab519164291f_19 (e : Evidence) :
    review check_ab519164291f_19 e = .conflict ↔ conflictFacts check_ab519164291f_19 e :=
  conflict_iff check_ab519164291f_19 e
example : tests check_ab519164291f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十四条（节选）　国有收藏单位不得将馆藏可移动红色资源赠送、出租或者出售。
直接禁止行为
-/
def check_9d14e8868137_24 : Rule := ⟨.direct, "国有收藏单位", "", "将馆藏可移动红色资源赠送、出租或者出售"⟩
theorem rule_9d14e8868137_24 (e : Evidence) :
    review check_9d14e8868137_24 e = .conflict ↔ conflictFacts check_9d14e8868137_24 e :=
  conflict_iff check_9d14e8868137_24 e
example : tests check_9d14e8868137_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
