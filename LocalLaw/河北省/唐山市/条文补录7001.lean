import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十九条（节选）　投资人以省级以上科技行政主管部门认定的高新技术作价出资的，其出资占企业注册资本的比例可以由投资各方协商约定。
条件与规范方向核对
-/
def check_e5b6c16f48c5_19 : Rule :=
  ⟨"投资人以省级以上科技行政主管部门认定的高新技术作价出资", .condition, "其出资占企业注册资本的比例", .option, "由投资各方协商约定"⟩
theorem rule_e5b6c16f48c5_19 (e : Evidence) :
    (review check_e5b6c16f48c5_19 e = .missing ∨ review check_e5b6c16f48c5_19 e = .prohibited) ↔
    conflict check_e5b6c16f48c5_19 e := conflict_iff check_e5b6c16f48c5_19 e
example : tests check_e5b6c16f48c5_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十一条（节选）　向市人大及其常委会提出的法规议案在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_f42f8f9dbd44_21 : Rule :=
  ⟨"向市人大及其常委会提出的法规议案在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_f42f8f9dbd44_21 (e : Evidence) :
    (review check_f42f8f9dbd44_21 e = .missing ∨ review check_f42f8f9dbd44_21 e = .prohibited) ↔
    conflict check_f42f8f9dbd44_21 e := conflict_iff check_f42f8f9dbd44_21 e
example : tests check_f42f8f9dbd44_21 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十七条（节选）　需要延期的，应当在期满前三十日内向原核发机关申请办理延期手续，经批准可延期一年。
条件与规范方向核对
-/
def check_67ab0d795a1d_37 : Rule :=
  ⟨"需要延期", .condition, "", .duty, "在期满前三十日内向原核发机关申请办理延期手续，经批准可延期一年"⟩
theorem rule_67ab0d795a1d_37 (e : Evidence) :
    (review check_67ab0d795a1d_37 e = .missing ∨ review check_67ab0d795a1d_37 e = .prohibited) ↔
    conflict check_67ab0d795a1d_37 e := conflict_iff check_67ab0d795a1d_37 e
example : tests check_67ab0d795a1d_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六十一条（节选）　建设单位或者个人在取得建设工程规划许可证后，应当委托具有相应测绘资质的单位现场放线，经建设工程规划许可证颁发机关验线合格并依法取得相关手续后方可施工。
事项发生阶段核对
-/
def check_67ab0d795a1d_61 : Rule :=
  ⟨"建设单位或者个人在取得建设工程规划许可证", .after, "", .duty, "委托具有相应测绘资质的单位现场放线，经建设工程规划许可证颁发机关验线合格并依法取得相关手续后方可施工"⟩
theorem rule_67ab0d795a1d_61 (e : Evidence) :
    (review check_67ab0d795a1d_61 e = .missing ∨ review check_67ab0d795a1d_61 e = .prohibited) ↔
    conflict check_67ab0d795a1d_61 e := conflict_iff check_67ab0d795a1d_61 e
example : tests check_67ab0d795a1d_61 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十二条（节选）　志愿者自发的以集体形式开展志愿服务活动的，应当由发起人将志愿服务计划和志愿服务活动情况，向其所在的志愿服务组织申请和备案。
条件与规范方向核对
-/
def check_871dc37d252a_12 : Rule :=
  ⟨"志愿者自发的以集体形式开展志愿服务活动", .condition, "", .duty, "由发起人将志愿服务计划和志愿服务活动情况，向其所在的志愿服务组织申请和备案"⟩
theorem rule_871dc37d252a_12 (e : Evidence) :
    (review check_871dc37d252a_12 e = .missing ∨ review check_871dc37d252a_12 e = .prohibited) ↔
    conflict check_871dc37d252a_12 e := conflict_iff check_871dc37d252a_12 e
example : tests check_871dc37d252a_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十条（节选）　单位和个人利用重要、珍贵档案的，档案馆应当以复制件代替原件。
条件与规范方向核对
-/
def check_1ee9238dac74_20 : Rule :=
  ⟨"单位和个人利用重要、珍贵档案", .condition, "档案馆", .duty, "以复制件代替原件"⟩
theorem rule_1ee9238dac74_20 (e : Evidence) :
    (review check_1ee9238dac74_20 e = .missing ∨ review check_1ee9238dac74_20 e = .prohibited) ↔
    conflict check_1ee9238dac74_20 e := conflict_iff check_1ee9238dac74_20 e
example : tests check_1ee9238dac74_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
