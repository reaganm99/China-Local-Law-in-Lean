import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十二条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_5d22049e413e_42 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_5d22049e413e_42 (e : Evidence) :
    review check_5d22049e413e_42 e = .matched ↔ backed check_5d22049e413e_42 e :=
  matched_iff check_5d22049e413e_42 e
example : tests check_5d22049e413e_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十三条（节选）　在公园、广场、街道、住宅小区等公共场所进行歌舞、体育锻炼以及高音播放、售卖商品等活动，应当遵守公共场所管理相关规定，
同一记录办理事项核对
-/
def check_91534527b6ac_33 : Rule :=
  ⟨"在公园、广场、街道、住宅小区等公共场所进行歌舞、体育锻炼以及高音播放、售卖商品等活动，应当", false, .actObserve, "公共场所管理相关规定"⟩
theorem rule_91534527b6ac_33 (e : Evidence) :
    review check_91534527b6ac_33 e = .matched ↔ backed check_91534527b6ac_33 e :=
  matched_iff check_91534527b6ac_33 e
example : tests check_91534527b6ac_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十四条（节选）　县（市）区人民政府民政部门应当划定农村公益性公墓服务区域范围，
同一记录办理事项核对
-/
def check_2973d5493536_14 : Rule :=
  ⟨"县（市）区人民政府民政部门应当", false, .actDemarcate, "农村公益性公墓服务区域范围"⟩
theorem rule_2973d5493536_14 (e : Evidence) :
    review check_2973d5493536_14 e = .matched ↔ backed check_2973d5493536_14 e :=
  matched_iff check_2973d5493536_14 e
example : tests check_2973d5493536_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第十七条（节选）　市、县（市）区人民政府发展和改革部门在建设项目立项等环节，应当审查海绵城市设施建设的必要性、目标、相关措施等内容。
同一记录办理事项核对
-/
def check_a7647e004743_17 : Rule :=
  ⟨"市、县（市）区人民政府发展和改革部门在建设项目立项等环节，应当", false, .actExamine, "海绵城市设施建设的必要性、目标、相关措施等内容"⟩
theorem rule_a7647e004743_17 (e : Evidence) :
    review check_a7647e004743_17 e = .matched ↔ backed check_a7647e004743_17 e :=
  matched_iff check_a7647e004743_17 e
example : tests check_a7647e004743_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第三十九条（节选）　报刊、广播、电视、网络等各类媒体应当开展生活垃圾分类管理的公益宣传，
同一记录办理事项核对
-/
def check_9309fe406a6e_39 : Rule :=
  ⟨"报刊、广播、电视、网络等各类媒体应当", false, .actCarryOut, "生活垃圾分类管理的公益宣传"⟩
theorem rule_9309fe406a6e_39 (e : Evidence) :
    review check_9309fe406a6e_39 e = .matched ↔ backed check_9309fe406a6e_39 e :=
  matched_iff check_9309fe406a6e_39 e
example : tests check_9309fe406a6e_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十七条（节选）　对污染严重的畜禽养殖密集区域，市、县（市）区人民政府应当制定综合治理方案，
同一记录办理事项核对
-/
def check_52fbd9d273eb_27 : Rule :=
  ⟨"对污染严重的畜禽养殖密集区域，市、县（市）区人民政府应当", false, .actMake, "综合治理方案"⟩
theorem rule_52fbd9d273eb_27 (e : Evidence) :
    review check_52fbd9d273eb_27 e = .matched ↔ backed check_52fbd9d273eb_27 e :=
  matched_iff check_52fbd9d273eb_27 e
example : tests check_52fbd9d273eb_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
