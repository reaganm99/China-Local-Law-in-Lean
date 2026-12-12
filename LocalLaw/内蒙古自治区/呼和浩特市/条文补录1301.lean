import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第七条（节选）　公路路产受国家法律保护，任何单位和个人均不得侵占和破坏；
直接禁止行为
-/
def check_36fb88c595ba_7 : Rule := ⟨.direct, "公路路产受国家法律保护，任何单位和个人均", "", "侵占和破坏"⟩
theorem rule_36fb88c595ba_7 (e : Evidence) :
    review check_36fb88c595ba_7 e = .conflict ↔ conflictFacts check_36fb88c595ba_7 e :=
  conflict_iff check_36fb88c595ba_7 e
example : tests check_36fb88c595ba_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第十九条（节选）　禁止破坏公路、公路用地范围内的绿化物。
直接禁止行为
-/
def check_36fb88c595ba_19 : Rule := ⟨.direct, "", "", "破坏公路、公路用地范围内的绿化物"⟩
theorem rule_36fb88c595ba_19 (e : Evidence) :
    review check_36fb88c595ba_19 e = .conflict ↔ conflictFacts check_36fb88c595ba_19 e :=
  conflict_iff check_36fb88c595ba_19 e
example : tests check_36fb88c595ba_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第二十条（节选）　重点养犬管理区内不得从事犬类养殖。
直接禁止行为
-/
def check_56534298c201_20 : Rule := ⟨.direct, "重点养犬管理区内", "", "从事犬类养殖"⟩
theorem rule_56534298c201_20 (e : Evidence) :
    review check_56534298c201_20 e = .conflict ↔ conflictFacts check_56534298c201_20 e :=
  conflict_iff check_56534298c201_20 e
example : tests check_56534298c201_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十六条（节选）　禁止再生水供水系统与自来水供水系统连接。
直接禁止行为
-/
def check_f939f8f6d0f4_16 : Rule := ⟨.direct, "", "", "再生水供水系统与自来水供水系统连接"⟩
theorem rule_f939f8f6d0f4_16 (e : Evidence) :
    review check_f939f8f6d0f4_16 e = .conflict ↔ conflictFacts check_f939f8f6d0f4_16 e :=
  conflict_iff check_f939f8f6d0f4_16 e
example : tests check_f939f8f6d0f4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第十六条（节选）　禁止使用外文拼写地名。
直接禁止行为
-/
def check_9eac690d36ba_16 : Rule := ⟨.direct, "", "", "使用外文拼写地名"⟩
theorem rule_9eac690d36ba_16 (e : Evidence) :
    review check_9eac690d36ba_16 e = .conflict ↔ conflictFacts check_9eac690d36ba_16 e :=
  conflict_iff check_9eac690d36ba_16 e
example : tests check_9eac690d36ba_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十一条（节选）　临时建设用地不得用于建设永久性的建筑物、构筑物及其他设施。
直接禁止行为
-/
def check_24cb41f81f3e_51 : Rule := ⟨.direct, "临时建设用地", "", "用于建设永久性的建筑物、构筑物及其他设施"⟩
theorem rule_24cb41f81f3e_51 (e : Evidence) :
    review check_24cb41f81f3e_51 e = .conflict ↔ conflictFacts check_24cb41f81f3e_51 e :=
  conflict_iff check_24cb41f81f3e_51 e
example : tests check_24cb41f81f3e_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十六条（节选）　在中小学、幼儿园现有用地内，不得兴建与教育教学无关的建筑物、构筑物和其他设施；
直接禁止行为
-/
def check_c2c3829f3f39_16 : Rule := ⟨.direct, "在中小学、幼儿园现有用地内，", "", "兴建与教育教学无关的建筑物、构筑物和其他设施"⟩
theorem rule_c2c3829f3f39_16 (e : Evidence) :
    review check_c2c3829f3f39_16 e = .conflict ↔ conflictFacts check_c2c3829f3f39_16 e :=
  conflict_iff check_c2c3829f3f39_16 e
example : tests check_c2c3829f3f39_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第十九条（节选）　禁止一切污染城市供水水源的行为。
直接禁止行为
-/
def check_b3d531296679_19 : Rule := ⟨.direct, "", "", "一切污染城市供水水源的行为"⟩
theorem rule_b3d531296679_19 (e : Evidence) :
    review check_b3d531296679_19 e = .conflict ↔ conflictFacts check_b3d531296679_19 e :=
  conflict_iff check_b3d531296679_19 e
example : tests check_b3d531296679_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十八条（节选）　禁止擅自动用、拆除、改装、迁移公共供水设施。
擅自行为限制
-/
def check_b3d531296679_28 : Rule := ⟨.unilateral, "", "擅自", "动用、拆除、改装、迁移公共供水设施"⟩
theorem rule_b3d531296679_28 (e : Evidence) :
    review check_b3d531296679_28 e = .conflict ↔ conflictFacts check_b3d531296679_28 e :=
  conflict_iff check_b3d531296679_28 e
example : tests check_b3d531296679_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第八条（节选）　在已建成和规划建设的集中供热管网范围内，不得批准新建、改建、扩建永久性燃煤锅炉。
直接禁止行为
-/
def check_56ef24c27cfe_8 : Rule := ⟨.direct, "在已建成和规划建设的集中供热管网范围内，", "", "批准新建、改建、扩建永久性燃煤锅炉"⟩
theorem rule_56ef24c27cfe_8 (e : Evidence) :
    review check_56ef24c27cfe_8 e = .conflict ↔ conflictFacts check_56ef24c27cfe_8 e :=
  conflict_iff check_56ef24c27cfe_8 e
example : tests check_56ef24c27cfe_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第七条（节选）　建筑设计为独立成套的房屋不得分割转让。
直接禁止行为
-/
def check_fc7e751185bc_7 : Rule := ⟨.direct, "建筑设计为独立成套的房屋", "", "分割转让"⟩
theorem rule_fc7e751185bc_7 (e : Evidence) :
    review check_fc7e751185bc_7 e = .conflict ↔ conflictFacts check_fc7e751185bc_7 e :=
  conflict_iff check_fc7e751185bc_7 e
example : tests check_fc7e751185bc_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十条（节选）　禁止在已经实行雨、污水分流的地区进行雨、污水混排。
直接禁止行为
-/
def check_8b736f9ce5ff_10 : Rule := ⟨.direct, "", "", "在已经实行雨、污水分流的地区进行雨、污水混排"⟩
theorem rule_8b736f9ce5ff_10 (e : Evidence) :
    review check_8b736f9ce5ff_10 e = .conflict ↔ conflictFacts check_8b736f9ce5ff_10 e :=
  conflict_iff check_8b736f9ce5ff_10 e
example : tests check_8b736f9ce5ff_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十二条（节选）　城市绿线内不得新建不符合城市绿化规划要求的各类建筑物、构筑物或者其他设施。
直接禁止行为
-/
def check_e4c762e9c138_42 : Rule := ⟨.direct, "城市绿线内", "", "新建不符合城市绿化规划要求的各类建筑物、构筑物或者其他设施"⟩
theorem rule_e4c762e9c138_42 (e : Evidence) :
    review check_e4c762e9c138_42 e = .conflict ↔ conflictFacts check_e4c762e9c138_42 e :=
  conflict_iff check_e4c762e9c138_42 e
example : tests check_e4c762e9c138_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十七条（节选）　高污染燃料禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_27e40f54ab2c_17 : Rule := ⟨.direct, "高污染燃料禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_27e40f54ab2c_17 (e : Evidence) :
    review check_27e40f54ab2c_17 e = .conflict ↔ conflictFacts check_27e40f54ab2c_17 e :=
  conflict_iff check_27e40f54ab2c_17 e
example : tests check_27e40f54ab2c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三十一条（节选）　禁止在人口集中区、机场周围、交通干线附近以及国家、自治区划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_27e40f54ab2c_31 : Rule := ⟨.direct, "", "", "在人口集中区、机场周围、交通干线附近以及国家、自治区划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_27e40f54ab2c_31 (e : Evidence) :
    review check_27e40f54ab2c_31 e = .conflict ↔ conflictFacts check_27e40f54ab2c_31 e :=
  conflict_iff check_27e40f54ab2c_31 e
example : tests check_27e40f54ab2c_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三十三条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_27e40f54ab2c_33 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_27e40f54ab2c_33 (e : Evidence) :
    review check_27e40f54ab2c_33 e = .conflict ↔ conflictFacts check_27e40f54ab2c_33 e :=
  conflict_iff check_27e40f54ab2c_33 e
example : tests check_27e40f54ab2c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二十四条（节选）　禁止擅自搭棚、设摊、设点、扩大经营面积等行为；
擅自行为限制
-/
def check_e2fa5d33bf04_24 : Rule := ⟨.unilateral, "", "擅自", "搭棚、设摊、设点、扩大经营面积等行为"⟩
theorem rule_e2fa5d33bf04_24 (e : Evidence) :
    review check_e2fa5d33bf04_24 e = .conflict ↔ conflictFacts check_e2fa5d33bf04_24 e :=
  conflict_iff check_e2fa5d33bf04_24 e
example : tests check_e2fa5d33bf04_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十九条（节选）　工会所有的财产、经费和政府拨给工会使用的不动产，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_267bdf562330_29 : Rule := ⟨.direct, "工会所有的财产、经费和政府拨给工会使用的不动产，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_267bdf562330_29 (e : Evidence) :
    review check_267bdf562330_29 e = .conflict ↔ conflictFacts check_267bdf562330_29 e :=
  conflict_iff check_267bdf562330_29 e
example : tests check_267bdf562330_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第十七条（节选）　禁止擅自安装顶灯、计程计价设备等运营设施假冒巡游车从事经营活动。
擅自行为限制
-/
def check_36f1bc958b6e_17 : Rule := ⟨.unilateral, "", "擅自", "安装顶灯、计程计价设备等运营设施假冒巡游车从事经营活动"⟩
theorem rule_36f1bc958b6e_17 (e : Evidence) :
    review check_36f1bc958b6e_17 e = .conflict ↔ conflictFacts check_36f1bc958b6e_17 e :=
  conflict_iff check_36f1bc958b6e_17 e
example : tests check_36f1bc958b6e_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十八条（节选）　不得非法干预、影响评标的过程和结果。
直接禁止行为
-/
def check_ec59706402f5_18 : Rule := ⟨.direct, "", "", "非法干预、影响评标的过程和结果"⟩
theorem rule_ec59706402f5_18 (e : Evidence) :
    review check_ec59706402f5_18 e = .conflict ↔ conflictFacts check_ec59706402f5_18 e :=
  conflict_iff check_ec59706402f5_18 e
example : tests check_ec59706402f5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第二十一条（节选）　禁止投标人向招标人或者评标委员会成员行贿谋取中标。
直接禁止行为
-/
def check_ec59706402f5_21 : Rule := ⟨.direct, "", "", "投标人向招标人或者评标委员会成员行贿谋取中标"⟩
theorem rule_ec59706402f5_21 (e : Evidence) :
    review check_ec59706402f5_21 e = .conflict ↔ conflictFacts check_ec59706402f5_21 e :=
  conflict_iff check_ec59706402f5_21 e
example : tests check_ec59706402f5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第二十六条（节选）　与投标人有经济关系、劳动关系或者与投标人的法定代表人、主要负责人存在近亲属关系等利害关系人不得进入相关工程的评标委员会。
直接禁止行为
-/
def check_ec59706402f5_26 : Rule := ⟨.direct, "与投标人有经济关系、劳动关系或者与投标人的法定代表人、主要负责人存在近亲属关系等利害关系人", "", "进入相关工程的评标委员会"⟩
theorem rule_ec59706402f5_26 (e : Evidence) :
    review check_ec59706402f5_26 e = .conflict ↔ conflictFacts check_ec59706402f5_26 e :=
  conflict_iff check_ec59706402f5_26 e
example : tests check_ec59706402f5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十条（节选）　评标委员会成员和有关的工作人员，不得透露对投标文件的评审、比较、中标候选人的推荐以及与评标有关的其他情况。
直接禁止行为
-/
def check_ec59706402f5_30 : Rule := ⟨.direct, "评标委员会成员和有关的工作人员，", "", "透露对投标文件的评审、比较、中标候选人的推荐以及与评标有关的其他情况"⟩
theorem rule_ec59706402f5_30 (e : Evidence) :
    review check_ec59706402f5_30 e = .conflict ↔ conflictFacts check_ec59706402f5_30 e :=
  conflict_iff check_ec59706402f5_30 e
example : tests check_ec59706402f5_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十四条（节选）　未评定A级的旅游区(点)，不得使用A级称谓或者标志进行宣传、经营。
直接禁止行为
-/
def check_664afed4335e_14 : Rule := ⟨.direct, "未评定A级的旅游区(点)，", "", "使用A级称谓或者标志进行宣传、经营"⟩
theorem rule_664afed4335e_14 (e : Evidence) :
    review check_664afed4335e_14 e = .conflict ↔ conflictFacts check_664afed4335e_14 e :=
  conflict_iff check_664afed4335e_14 e
example : tests check_664afed4335e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十二条（节选）　非星级饭店(宾馆)不得使用星级称谓和标志进行宣传、经营。
直接禁止行为
-/
def check_664afed4335e_22 : Rule := ⟨.direct, "非星级饭店(宾馆)", "", "使用星级称谓和标志进行宣传、经营"⟩
theorem rule_664afed4335e_22 (e : Evidence) :
    review check_664afed4335e_22 e = .conflict ↔ conflictFacts check_664afed4335e_22 e :=
  conflict_iff check_664afed4335e_22 e
example : tests check_664afed4335e_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十四条（节选）　不得使用不符合工程质量要求的建筑材料和构配件。
直接禁止行为
-/
def check_5da3b8f500b4_24 : Rule := ⟨.direct, "", "", "使用不符合工程质量要求的建筑材料和构配件"⟩
theorem rule_5da3b8f500b4_24 (e : Evidence) :
    review check_5da3b8f500b4_24 e = .conflict ↔ conflictFacts check_5da3b8f500b4_24 e :=
  conflict_iff check_5da3b8f500b4_24 e
example : tests check_5da3b8f500b4_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十七条（节选）　禁止丧事中的封建迷信活动。
直接禁止行为
-/
def check_8804e5c6d0ff_17 : Rule := ⟨.direct, "", "", "丧事中的封建迷信活动"⟩
theorem rule_8804e5c6d0ff_17 (e : Evidence) :
    review check_8804e5c6d0ff_17 e = .conflict ↔ conflictFacts check_8804e5c6d0ff_17 e :=
  conflict_iff check_8804e5c6d0ff_17 e
example : tests check_8804e5c6d0ff_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三十三条（节选）　严格控制新建经营性公墓的数量和规模，禁止以租代征利用土地新建经营性公墓。
直接禁止行为
-/
def check_8804e5c6d0ff_33 : Rule := ⟨.direct, "严格控制新建经营性公墓的数量和规模，", "", "以租代征利用土地新建经营性公墓"⟩
theorem rule_8804e5c6d0ff_33 (e : Evidence) :
    review check_8804e5c6d0ff_33 e = .conflict ↔ conflictFacts check_8804e5c6d0ff_33 e :=
  conflict_iff check_8804e5c6d0ff_33 e
example : tests check_8804e5c6d0ff_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四十一条（节选）　禁止非法出租、转让墓穴。
直接禁止行为
-/
def check_8804e5c6d0ff_41 : Rule := ⟨.direct, "", "", "非法出租、转让墓穴"⟩
theorem rule_8804e5c6d0ff_41 (e : Evidence) :
    review check_8804e5c6d0ff_41 e = .conflict ↔ conflictFacts check_8804e5c6d0ff_41 e :=
  conflict_iff check_8804e5c6d0ff_41 e
example : tests check_8804e5c6d0ff_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十四条（节选）　其他任何组织或者个人不得向社会发布公众气象预报、灾害性天气警报。
直接禁止行为
-/
def check_0b71e1d3bd4a_14 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布公众气象预报、灾害性天气警报"⟩
theorem rule_0b71e1d3bd4a_14 (e : Evidence) :
    review check_0b71e1d3bd4a_14 e = .conflict ↔ conflictFacts check_0b71e1d3bd4a_14 e :=
  conflict_iff check_0b71e1d3bd4a_14 e
example : tests check_0b71e1d3bd4a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十五条（节选）　管道燃气覆盖范围内的住宅小区，不得建设液化、压缩瓶组气化站等供气设施。
直接禁止行为
-/
def check_88d370355f8e_15 : Rule := ⟨.direct, "管道燃气覆盖范围内的住宅小区，", "", "建设液化、压缩瓶组气化站等供气设施"⟩
theorem rule_88d370355f8e_15 (e : Evidence) :
    review check_88d370355f8e_15 e = .conflict ↔ conflictFacts check_88d370355f8e_15 e :=
  conflict_iff check_88d370355f8e_15 e
example : tests check_88d370355f8e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第三十一条（节选）　燃气燃烧器具经营者不得销售不符合安全标准和国家明令淘汰的产品。
直接禁止行为
-/
def check_88d370355f8e_31 : Rule := ⟨.direct, "燃气燃烧器具经营者", "", "销售不符合安全标准和国家明令淘汰的产品"⟩
theorem rule_88d370355f8e_31 (e : Evidence) :
    review check_88d370355f8e_31 e = .conflict ↔ conflictFacts check_88d370355f8e_31 e :=
  conflict_iff check_88d370355f8e_31 e
example : tests check_88d370355f8e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十一条（节选）　禁止销售无合格证、无厂名厂址等来源不明和不符合电动自行车国家标准、未获得强制性产品认证的电动自行车。
直接禁止行为
-/
def check_fd4f3347fa18_11 : Rule := ⟨.direct, "", "", "销售无合格证、无厂名厂址等来源不明和不符合电动自行车国家标准、未获得强制性产品认证的电动自行车"⟩
theorem rule_fd4f3347fa18_11 (e : Evidence) :
    review check_fd4f3347fa18_11 e = .conflict ↔ conflictFacts check_fd4f3347fa18_11 e :=
  conflict_iff check_fd4f3347fa18_11 e
example : tests check_fd4f3347fa18_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第九条（节选）　不得随意勒令学生退学。
直接禁止行为
-/
def check_6763d18b9d4d_9 : Rule := ⟨.direct, "", "", "随意勒令学生退学"⟩
theorem rule_6763d18b9d4d_9 (e : Evidence) :
    review check_6763d18b9d4d_9 e = .conflict ↔ conflictFacts check_6763d18b9d4d_9 e :=
  conflict_iff check_6763d18b9d4d_9 e
example : tests check_6763d18b9d4d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第八条（节选）　任何个人和组织不得制作、复制、发布、传播网络虚假信息；
直接禁止行为
-/
def check_fd355c1b82ca_8 : Rule := ⟨.direct, "任何个人和组织", "", "制作、复制、发布、传播网络虚假信息"⟩
theorem rule_fd355c1b82ca_8 (e : Evidence) :
    review check_fd355c1b82ca_8 e = .conflict ↔ conflictFacts check_fd355c1b82ca_8 e :=
  conflict_iff check_fd355c1b82ca_8 e
example : tests check_fd355c1b82ca_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十九条（节选）　禁止生产、销售、使用国家明令淘汰或者未登记的农药。
直接禁止行为
-/
def check_869544b9b7d2_19 : Rule := ⟨.direct, "", "", "生产、销售、使用国家明令淘汰或者未登记的农药"⟩
theorem rule_869544b9b7d2_19 (e : Evidence) :
    review check_869544b9b7d2_19 e = .conflict ↔ conflictFacts check_869544b9b7d2_19 e :=
  conflict_iff check_869544b9b7d2_19 e
example : tests check_869544b9b7d2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第二十条（节选）　禁止将城镇生活垃圾、污泥、工业废物直接用作肥料。
直接禁止行为
-/
def check_869544b9b7d2_20 : Rule := ⟨.direct, "", "", "将城镇生活垃圾、污泥、工业废物直接用作肥料"⟩
theorem rule_869544b9b7d2_20 (e : Evidence) :
    review check_869544b9b7d2_20 e = .conflict ↔ conflictFacts check_869544b9b7d2_20 e :=
  conflict_iff check_869544b9b7d2_20 e
example : tests check_869544b9b7d2_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十三条（节选）　不得用于供水企业日常开支或者人员工资奖金等支出。
直接禁止行为
-/
def check_f1a076bad943_13 : Rule := ⟨.direct, "", "", "用于供水企业日常开支或者人员工资奖金等支出"⟩
theorem rule_f1a076bad943_13 (e : Evidence) :
    review check_f1a076bad943_13 e = .conflict ↔ conflictFacts check_f1a076bad943_13 e :=
  conflict_iff check_f1a076bad943_13 e
example : tests check_f1a076bad943_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十九条（节选）　禁止用自来水进行水产养殖或者农业灌溉。
直接禁止行为
-/
def check_f1a076bad943_29 : Rule := ⟨.direct, "", "", "用自来水进行水产养殖或者农业灌溉"⟩
theorem rule_f1a076bad943_29 (e : Evidence) :
    review check_f1a076bad943_29 e = .conflict ↔ conflictFacts check_f1a076bad943_29 e :=
  conflict_iff check_f1a076bad943_29 e
example : tests check_f1a076bad943_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二十四条（节选）　禁止擅自在文化轴带内的公共文化设施、艺术作品等设施上涂写、刻画、张贴、悬挂各类广告、宣传品、告示牌。
擅自行为限制
-/
def check_81a747b44da5_24 : Rule := ⟨.unilateral, "", "擅自", "在文化轴带内的公共文化设施、艺术作品等设施上涂写、刻画、张贴、悬挂各类广告、宣传品、告示牌"⟩
theorem rule_81a747b44da5_24 (e : Evidence) :
    review check_81a747b44da5_24 e = .conflict ↔ conflictFacts check_81a747b44da5_24 e :=
  conflict_iff check_81a747b44da5_24 e
example : tests check_81a747b44da5_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十五条（节选）　禁止擅自挪动和损毁、刻划、涂污长城保护标志及其保护设施。
擅自行为限制
-/
def check_c3a324e72b22_25 : Rule := ⟨.unilateral, "", "擅自", "挪动和损毁、刻划、涂污长城保护标志及其保护设施"⟩
theorem rule_c3a324e72b22_25 (e : Evidence) :
    review check_c3a324e72b22_25 e = .conflict ↔ conflictFacts check_c3a324e72b22_25 e :=
  conflict_iff check_c3a324e72b22_25 e
example : tests check_c3a324e72b22_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
